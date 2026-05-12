https://wiki.hyperhdr.eu/Compiling-HyperHDR#native-build

# nixos-hyprhdr

## Setup & Build

Fresh cleanup (remove cloned source, config, cache, and user service files):

```bash
bash cleanup.sh
```

Non-interactive cleanup:

```bash
bash cleanup.sh --yes
```

Build:

```bash
nix-shell --run 'bash script.sh'
```

Run app only (after build):

```bash
nix-shell --run 'cd hyperhdr/build && bin/hyperhdr -d'
```

## Troubleshooting Philips Hue Bridge Connection

If HyperHDR fails to create a client key for Hue bridge, check:

1. **Network connectivity to bridge:**
   ```bash
   # Find Hue bridge on network (requires mdns support)
   nix-shell --run 'avahi-browse -a' | grep -i hue
   
   # Or if you know the IP, test connectivity:
   ping <hue-bridge-ip>
   ```

2. **Verify mDNS/Bonjour availability:**
   ```bash
   nix-shell --run 'which avahi-resolve || which mdns-sd'
   ```

3. **Rebuild with discovery dependencies:**
   - If bridge cannot be discovered, ensure `shell.nix` includes `avahi` and `mdns` packages (already added)
   - Run `rm -rf hyperhdr/build && nix-shell --run 'bash script.sh'` to rebuild with new packages

