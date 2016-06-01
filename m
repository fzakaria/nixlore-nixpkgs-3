From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wayland & weston: 1.10.0 -> 1.11.0
Date: Wed, 01 Jun 2016 08:34:39 +0000
Message-ID: <15887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15887
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[wayland announcement / changelog](https://lists.freedesktop.org/archives/wayland-devel/2016-June/029163.html)
[weston announcement / changelog](https://lists.freedesktop.org/archives/wayland-devel/2016-June/029163.html)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Travis: 

```
The log length has exceeded the limit of 4 MB (this usually means that the test suite is raising the same exception over and over).
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15887
base-commit: 2577f4af0e695fdf2e3b8c0f01a96ca10fb26c25
