# Nix Flake Cheat Sheet

## Templates

```bash
# Register template collections (once)
nix registry add dev github:the-nix-way/dev-templates
nix registry add akirak github:akirak/flake-templates

# List registries and available templates
nix registry list
nix flake show dev
nix flake show akirak

# Create a new project directory
nix flake new -t dev#rust my-project

# Initialize an existing directory
nix flake init -t dev#c-cpp
```

Common templates: `dev#c-cpp`, `dev#rust`, `dev#zig`, `dev#java`, `dev#node`, `dev#haskell`, `dev#ocaml`, `akirak#python-uv-simple`, `akirak#node-typescript`.

## Terminal

```bash
nix develop                  # Activate environment
exit                         # Deactivate environment
nix develop -c cargo build   # Run a single command
nix shell nixpkgs#zig         # Temporarily use a package
```

## VS Code + direnv

```bash
# Create .envrc only if it does not already exist
[ -f .envrc ] || echo 'use flake' > .envrc
direnv allow                 # Authorize environment
direnv deny                  # Revoke authorization
direnv reload                # Reload environment
code .                       # Open project
```

Requires the VS Code direnv extension. No terminal shell hook is needed for manual activation with `nix develop`.

## Maintenance

```bash
nix flake show               # Inspect outputs
nix flake lock               # Create or complete lock file
nix flake update             # Update all inputs
nix flake update nixpkgs     # Update a specific input
nix flake check              # Validate and run declared checks
nix store gc                 # Collect unused store paths
```

Commit `flake.nix`, `flake.lock` and `.envrc`. Add `.direnv/` to `.gitignore`. In Git repositories, stage new files referenced by the flake so Nix can see them.
