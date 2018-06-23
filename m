From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross jobs failing on Hydra
Date: Sat, 23 Jun 2018 01:11:13 +0000
Message-ID: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a meta-issue for tracking failing cross compilation jobs on Hydra. Please help us out and investigate causes and find potential solutions! We want to 18.09 to have great cross compilation support.

- [x] [aarch64-musl.nixUnstable.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/aarch64-musl.nixUnstable.x86_64-linux)
- [ ] [android64.nix.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/android64.nix.x86_64-linux)
- [ ] [android64.nixUnstable.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/android64.nixUnstable.x86_64-linux)
- [ ] [crossMingw32.haskell.packages.ghc822.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingw32.haskell.packages.ghc822.hello.x86_64-linux)
- [ ] [crossMingw32.haskell.packages.ghcHEAD.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingw32.haskell.packages.ghcHEAD.hello.x86_64-linux)
- [x] [crossMingw32.libunistring.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingw32.libunistring.x86_64-linux)
- [ ] [crossMingw32.windows.wxMSW.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingw32.windows.wxMSW.x86_64-linux)
- [ ] [crossMingwW64.haskell.packages.ghc822.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingwW64.haskell.packages.ghc822.hello.x86_64-linux)
- [ ] [crossMingwW64.haskell.packages.ghcHEAD.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingwW64.haskell.packages.ghcHEAD.hello.x86_64-linux)
- [x] [crossMingwW64.libunistring.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingwW64.libunistring.x86_64-linux)
- [ ] [crossMingwW64.windows.wxMSW.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingwW64.windows.wxMSW.x86_64-linux)
- [x] [rpi-musl.haskell.packages.ghcHEAD.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/rpi-musl.haskell.packages.ghcHEAD.hello.x86_64-linux)
- [x] [rpi-musl.nixUnstable.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/rpi-musl.nixUnstable.x86_64-linux)
- [x] [rpi.haskell.packages.ghcHEAD.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/rpi.haskell.packages.ghcHEAD.hello.x86_64-linux)
- [x] [rpi.nixUnstable.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/rpi.nixUnstable.x86_64-linux)
- [x] [x86_64-musl.haskell.packages.ghc822.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/x86_64-musl.haskell.packages.ghc822.hello.x86_64-linux)
- [x] [x86_64-musl.haskell.packages.ghcHEAD.hello.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/cross-trunk/x86_64-musl.haskell.packages.ghcHEAD.hello.x86_64-linux)

The file that lists these is pkgs/top-level/release-cross.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42407
