What started as some humble Bash settings and a few Vim defaults has grown into a large set of custom configs.  Over time I wanted all of the programs I've come to rely on to be installed and configured (mostly) automatically, and any changes to be tracked in version control.

In this repo there are a few configs I use across machines, a set of macos settings to be programmatically installed on any new macs, a manifest of apps and programs (the brewfile), and a script to pull it all together. I hope you find something in here that's uesful!


### Bootstrapping a new Mac

1. Download `init/setup.sh` from the private bootstrap location.

2. Run `bash setup.sh`.

3. The script installs Homebrew, opens GitHub's browser-based login flow, and
   clones this repository over SSH. Complete that login from any available
   device. 1Password does not need to be installed first.

4. The script installs the Brewfile, links the dotfiles, installs the global
   Mise tools, sets Homebrew Bash as the login shell, and applies the macOS defaults.

5. Restart the Mac to apply all macOS settings.

### Karabiner-Elements

The `karabiner/` directory is the tracked Karabiner-Elements configuration.
The link script links it to `~/.config/karabiner`.

Use the Karabiner-Elements app to edit the configuration.
Then review and commit the changes in this repository.
Karabiner automatic backups are local recovery files and are not tracked.

### Update an existing Mac

```sh
git -C "$HOME/dotfiles" pull --ff-only
bash "$HOME/dotfiles/init/symlink_script.sh"
brew bundle install --no-upgrade --file="$HOME/Brewfile"
bash "$HOME/dotfiles/init/set-login-shell.sh"
mise install
```

If an existing file is in the way, the link script moves it to `~/dotfiles_old/`.
Run `brew bundle cleanup --file="$HOME/Brewfile"` without `--force` to see what is installed but not listed. The Brewfile is not a complete list of installed apps.

If `docker compose version` fails and there is no existing plugin at the destination, link the Homebrew plugin:

```sh
mkdir -p "$HOME/.docker/cli-plugins"
ln -s "$(brew --prefix docker-compose)/bin/docker-compose" "$HOME/.docker/cli-plugins/docker-compose"
```

### Rex

Install Rex from the [Rex download page](https://www.superlogical.com/rex/docs/installation).
The Brewfile installs `terminal-browser`, not Rex.
In **Settings > Terminal > Shell**, leave **Startup command** empty so Rex uses the macOS login shell.
After setup, open a new Rex tab and run `echo "$BASH_VERSION"` to check that it uses Homebrew Bash.

The link script links `rex/init.lua` to `~/.config/rex/init.lua`.
This file sets the shared keyboard shortcuts on the machine running the Rex server.
Run `rex config check` to check it.
Then run `rex config reload` to apply it.

The [Rex Mac Settings reference](https://www.superlogical.com/rex/docs/reference/mac-settings) does not document an export or sync option for the full Mac app settings.
To copy the selected appearance, layout, and font settings in this repo, quit Rex and run:

```sh
bash "$HOME/dotfiles/rex/apply-mac-preferences.sh"
```

Open Rex again after the script finishes.
The script overwrites only the settings it lists.
It uses internal preference keys, which may change in a Rex update.
If you edit one of those settings in Rex, update the script to share the change.
Do not copy the full preference file. It also contains device state.

Set up the following in the app on each Mac:

- Import the palettes from `~/dotfiles/rex/themes/` under **Settings > Themes > Import Theme**. To match Pi's default theme pair, select **Solarized Light** under **Light Mode** and **Solarized Dark** under **Dark Mode** after importing.
- To preserve Pi's text colors, turn off **Force Theme Palette for Text** under **Settings > Terminal > Colors**. Rex can turn this on when you import a palette.
- Enable coding agent integration under **Settings > Integrations > Coding Agents** if you want Rex to install its skill and hooks.
- Set up permissions and remote hosts only as needed.

### Rectangle

The `rectangle/RectangleConfig.json` file is the tracked Rectangle configuration.
Rectangle does not accept a symlink for its import file.

During setup, `init/prepare_rectangle_config.sh` copies the tracked file to Rectangle's one-time import location.
When Rectangle starts, select **Apply** to import it.
Rectangle renames the import file after it applies the configuration.

If you change Rectangle settings, export the configuration from Rectangle settings to `rectangle/RectangleConfig.json`.
Then review and commit the change.

### BetterTouchTool archive

`bettertouchtool/pre-migration.bttpreset` is the exported BetterTouchTool configuration before the migration.
It is an archive for rollback and reference.

### Assumptions

`setup.sh` is built to work on *this repo* or a repo that conforms to the (exact) structure of files in this one.  If you want to use it for your own bootstrapping, I recommend reading through the script and changing anything you may need to. For a more general purpose and less opinionated bootstrap approach, check out Mike McQuaid's [strap](https://github.com/MikeMcQuaid/strap).
