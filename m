From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] google-music-scripts: 4.0.1 -> 4.3.0
Date: Thu, 02 Apr 2020 07:29:23 +0000
Message-ID: <84081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84081
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
going through r-ryantm logs

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
https://github.com/NixOS/nixpkgs/pull/84081
1 package marked as broken and skipped:
python38Packages.google-music

11 package built:
google-music-scripts python37Packages.audio-metadata python37Packages.google-music python37Packages.google-music-proto python37Packages.google-music-utils python37Packages.httpx python37Packages.tbm-utils python38Packages.audio-metadata python38Packages.google-music-proto python38Packages.google-music-utils python38Packages.tbm-utils
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84081
base-commit: 5081a68a3ac2bf9518e8ac3389676dc505f48ad4
