From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bspwm: 1.9.1 -> 1.9.2
Date: Fri, 23 Dec 2016 00:09:54 +0000
Message-ID: <21367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21367
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[changelog](https://github.com/baskerville/bspwm/blob/master/doc/CHANGELOG.md#from-091-to-092)

0.9.1 was released in March, 0.9.2 in October.

###### Things done

- [ ] Tested using sandboxing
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

Apologies if I've done anything wrong, I've only been using NixOS for a few hours. I've built and installed this update on my local system with no issues. To do so I rolled back my clone of this repo to my `nixos-version` commit, and used `sudo nixos-rebuild -I nixpkgs=/home/rory/nixpkgs switch --fast`. The correct version seems to be running based on features, the output of `bspwm -v`, and the path present in the output of `ps`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21367
base-commit: 556ca974aa0750c7a120d952601ebaacd1a658c3
