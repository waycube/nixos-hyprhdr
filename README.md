https://wiki.hyperhdr.eu/Compiling-HyperHDR#native-build

# nixos-hyprhdr

Fresh cleanup (remove cloned source, config, cache, and user service files):

```bash
bash cleanup.sh
```

Non-interactive cleanup:

```bash
bash cleanup.sh --yes
```

```bash
nix-shell --run 'bash script.sh'
```

Run app only (after build):

```bash
nix-shell --run 'cd hyperhdr/build && bin/hyperhdr -d'
```

