From: "mx4492" <mx4492@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] txt2man: enable darwin platform
Date: Thu, 08 Sep 2016 07:29:27 +0000
Message-ID: <18417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18417
X-GitHub-Login: mx4492
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested on Mac OS X 10.10, Nix 1.11.4 with:

```
nix-build -A txt2man
result/txt2man
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18417
base-commit: 6dc9ed317c3d9a42818b76dadaab32ec37b2a040
