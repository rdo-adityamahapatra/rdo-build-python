#!/bin/bash
# This script creates wrappers for Python scripts with absolute shebangs
# to make them portable using relative paths

set -e

PYTHON_BIN_DIR="${1:-/opt/python/3.9.13/bin}"

cd "$PYTHON_BIN_DIR"

echo "Fixing shebangs in $PYTHON_BIN_DIR..."

for script in *; do
    # Skip if not a regular file or is a symlink
    if [ ! -f "$script" ] || [ -h "$script" ]; then
        continue
    fi
    
    # Skip Python binaries themselves
    case "$script" in
        python3.9|python3.9d|python3.9d-config)
            continue
            ;;
    esac
    
    # Check if file has absolute Python shebang
    if head -1 "$script" 2>/dev/null | grep -q "^#!/opt/python"; then
        echo "  Wrapping: $script"
        mv "$script" "${script}.original"
        
        # Create wrapper script with relative path
        cat > "$script" <<'EOF'
#!/bin/sh
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
exec "$SCRIPT_DIR/python3.9" "$SCRIPT_DIR/$(basename "$0").original" "$@"
EOF
        
        chmod +x "$script"
    fi
done

echo "Done!"
