From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plymouth: add breeze-plymouth as default theme
Date: Mon, 11 Dec 2017 20:59:59 +0000
Message-ID: <32578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32578
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This uses the nixos-branded breeze-plymouth theme as the default. This is nicer in my opinion than the default (I've attached photos, since I couldn't figure out how to take a screenshot when plymouth is running). Maybe even nice enough to enable plymouth by default?

Old default (this animates with the logo fading in and out):
![Old default](https://user-images.githubusercontent.com/1699466/33853382-b6eb06de-deb5-11e7-94bb-960a896c5021.jpg)

New default (spinner animates):
![New default](https://user-images.githubusercontent.com/1699466/33853437-da80b7ec-deb5-11e7-8220-ed8a62600ee1.jpg)

@abbradar

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32578
base-commit: d29cee773c09b770ad04e625f30b24f604cf7829
