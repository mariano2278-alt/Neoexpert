# Neoexpert SketchUp Extension

A SketchUp Ruby extension, structured the way the Extension Warehouse expects.

## Layout

```
src/
  neoexpert_extension.rb   # loader: registers the extension with SketchUp
  neoexpert/
    main.rb                 # menu + toolbar setup (loaded on first use)
    core.rb                  # actual feature code
```

## Developing

SketchUp loads extensions from its `Plugins` folder. Symlink this repo's `src`
contents in for live development instead of copying:

- macOS: `~/Library/Application Support/SketchUp <version>/SketchUp/Plugins`
- Windows: `%AppData%\SketchUp\SketchUp <version>\SketchUp\Plugins`

```sh
ln -s "$(pwd)/src/neoexpert_extension.rb" "<Plugins dir>/neoexpert_extension.rb"
ln -s "$(pwd)/src/neoexpert" "<Plugins dir>/neoexpert"
```

Restart SketchUp (or use the Ruby Console: `load "neoexpert_extension.rb"` after
editing) to pick up changes. The extension adds a "Neoexpert: Hello World" item
under Plugins and a matching toolbar button.

## Packaging

To ship as a `.rbz` (the format Extension Warehouse / `Extension Manager`
installs), zip the contents of `src/` so that `neoexpert_extension.rb` and the
`neoexpert/` folder sit at the root of the archive, then rename it `.rbz`.
