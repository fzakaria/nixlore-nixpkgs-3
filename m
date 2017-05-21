From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rodjek/vim-puppet: init
Date: Sun, 21 May 2017 13:12:39 +0000
Message-ID: <25965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25965
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`vim-puppet` is a helpful plugin which is needed to get syntax highlighting for Puppet.

I generated the vim-nix expressions as described here: https://github.com/NixOS/nixpkgs/blob/6fc56fa8d4c7ba259e44080c1c34a0d74a276eb2/pkgs/misc/vim-plugins/default.nix#L19

After that I confirmed the build by running the following command:

```
nix-build -A vimPlugins
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25965
base-commit: 6f7347ec5849e30f733fc4ece5389bbb4db46c6b
