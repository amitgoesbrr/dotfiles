# Dotfiles

My personal dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Quick Start

```bash
# Clone the repository
git clone https://github.com/amitgoesbrr/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Install stow (if not installed)
brew install stow

# Stow the packages you want
stow gemini-cli
```

## Packages

| Package      | Description              | Stow Command      |
| ------------ | ------------------------ | ----------------- |
| `gemini-cli` | Gemini CLI configuration | `stow gemini-cli` |

## How Stow Works

Each folder in this repo mirrors your home directory structure. When you run `stow <package>`, it creates symlinks from your home directory to the files in that package.

```
dotfiles/
└── gemini-cli/
    └── .gemini/           # Will be linked to ~/.gemini/
        ├── settings.json
        ├── GEMINI.md
        └── commands/
```

After running `stow gemini-cli`:

```
~/.gemini -> ~/dotfiles/gemini-cli/.gemini
```

## Managing Packages

```bash
# Install a package (create symlinks)
stow <package>

# Uninstall a package (remove symlinks)
stow -D <package>

# Reinstall a package (remove and recreate symlinks)
stow -R <package>
```

## Adding New Packages

1. Create a new folder with the package name
2. Inside it, mirror the home directory structure
3. Run `stow <new-package>`

Example for adding a new config:

```bash
mkdir -p nvim/.config/nvim
# Add your nvim config files
stow nvim
```

## Environment Variables

Some MCP servers require API tokens. **Never commit secrets to git!**

### Setup (after stow)

```bash
# Copy template to home directory
cp .secret-tokens.template ~/.secret-tokens
chmod 600 ~/.secret-tokens

# Edit and add your tokens
nano ~/.secret-tokens

# Add to ~/.zshrc or ~/.bashrc:
[[ -f ~/.secret-tokens ]] && source ~/.secret-tokens

# Reload
source ~/.zshrc
```

### Required Tokens

| Variable | Used By | How to Get |
|----------|---------|------------|
| `PLAYWRIGHT_MCP_EXTENSION_TOKEN` | Playwright MCP | Playwright extension setup |
| `GITHUB_PERSONAL_ACCESS_TOKEN` | GitHub MCP | [GitHub Settings → Developer Settings → PAT](https://github.com/settings/tokens) |
