From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] epson-alc1100: init at version 1.2-0
Date: Fri, 05 May 2017 07:02:02 +0000
Message-ID: <25525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25525
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Driver for printer Epson AcuLaser C1100

###### Motivation for this change
I need this driver for printing.
It works except for Duplex printing, which worked only on Windows XP for me.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Regarding the licence, I have not found the licence around and that link now redirects to the home page.
A copy of that licence is in the package the build script downloads. I have no idea if it's free so I've marked it as non free because I didn't know the right thing to do.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25525
base-commit: 96c0a6db3aeb08b71a670170298bb0913937f4fe
