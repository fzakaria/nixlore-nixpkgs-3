From: "despairblue" <despairblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flow: 0.28.0 -> 0.30.0
Date: Tue, 09 Aug 2016 14:52:24 +0000
Message-ID: <17613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17613
X-GitHub-Login: despairblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I needed an up to date version.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
  **No idea how. It says: `The option 'useChroot' defined in '/etc/nixos/configuration.nix' does not exist.`**
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  **No idea how.**
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  **No idea how. I ran `nix-env -i flow -f .` to build and install it. And `nix-build -A flow`.**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'd be happy to fulfill the other tasks, I just need some guidance.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17613
base-commit: b0b0a45bb1277e77528a0216a0f697540ef659a6
