# marta-fork

A [Marta](https://marta.sh) file manager plugin that opens the current directory in [Fork](https://git-fork.com), a fast and friendly Git client for macOS.

## Install

### Prerequisites

- [Marta](https://marta.sh) file manager
- [Fork](https://git-fork.com) git client (`brew install --cask fork`)

### Plugin installation

```bash
git clone https://github.com/yannrapaport/marta-fork.git
cd marta-fork
./install.sh
```

Then restart Marta.

### Manual installation

Copy `git-browser.lua` to `~/Library/Application Support/org.yanex.marta/Plugins/`.

## Usage

1. Open Marta and navigate to a git repository
2. Press `Cmd+Shift+P` to open the action panel
3. Search for **"Git: Open in Fork"**
4. Fork opens with the current repository

### Keyboard shortcut

Add a keybinding in your Marta config (`~/.config/marta/conf.marco`):

```
behavior {
    core.actions.keyBindings {
        "dev.yann.git-browser.open" "Shift+Cmd+G"
    }
}
```

## Extending

The plugin is a single Lua file. To add more actions, append to `git-browser.lua`:

```lua
action {
    id = "my-action",
    name = "Git: My Action",
    apply = function(context)
        local folder = tostring(context.activePane.model.folder)
        -- your code here
    end
}
```

See the [Marta Plugin API docs](https://marta.sh/api/) for the full reference.

## License

MIT
