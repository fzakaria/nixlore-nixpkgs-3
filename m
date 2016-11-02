From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_memcached:_1.4.20_->_1.4.32_for_CVE-2016-8704,_CVE-?= =?utf-8?q?2016-8705,_CVE-201=E2=80=A6?=
Date: Wed, 02 Nov 2016 10:23:22 +0000
Message-ID: <20079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20079
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://lwn.net/Vulnerabilities/705214/
https://github.com/NixOS/nixpkgs/issues/20078

###### Things done

- [x] Tested using sandboxing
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


…6-8706

https://lwn.net/Vulnerabilities/705214/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20079
base-commit: e1939ed0568b11eba481121e10f9162e0a43acfd
