From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 21 Jun 2016 10:24:50 +0000
Message-ID: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I finally got from words to deeds._ Please, test your use cases!
- It's today's snapshot.
- TUG mirroring works now. It will slowly start to fail, but I've got a snapshot of all files, so we can fix that up later.
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of **some** binary files (usually in `./result/bin/`)

---

Note: only basic testing has been done so far; also see FIXME items.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16391
base-commit: 393e646e4fab06b58542ace3ca2a90eab22c809d
