From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wayland-protocols: 1.3 -> 1.4
Date: Mon, 23 May 2016 14:38:46 +0000
Message-ID: <15644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15644
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

> This release include one new stable protocol extension:
> 
>  . viewporter
> 
> The viewporter porter has previously been known as "wl_scaler" and enables a
> client to crop and scale a surface server side. Clients and compositors
> previously implementing support for wl_scaler should adapt accordingly. See the
> corresponding XML file for details.
> 
> Other changes included in this release are various grammatical corrections to the
> presentation-time, tablet, relative-pointer, pointer-constraints, linux-dmabuf,
> input-method and fullscreen-shell protocols.
> 
> It's now also possible to use autotools build files to install on platforms
> where the host CPU is not recognized.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15644
base-commit: 77028b1e8db27602f61d8c32547849ea42ee97c9
