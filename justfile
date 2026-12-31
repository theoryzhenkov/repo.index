default:
    @just --list

# Create .env and approve .envrc, after cloning
setup:
    [ -f .env ] || cp .env.example .env
    direnv allow .

# Build the image and serve the page on http://localhost:8080
serve:
    docker build $(docker-args) -t index-theor-net .
    docker run --rm -p 8080:80 index-theor-net

check:
    nixfmt --check flake.nix
