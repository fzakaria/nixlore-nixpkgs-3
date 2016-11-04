From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.ansible2: 2.1.2.0 -> 2.2.0.0
Date: Fri, 04 Nov 2016 17:09:26 +0000
Message-ID: <20163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20163
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump version to latest upstream release.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

New reverse dependency package [kargo](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/kargo/default.nix) compiled just fine with `nox-review` and the binary seemed to function with basic CLI flags, but I wasn't sure how to test beyond that. Ansible itself was fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20163
base-commit: 20e81f7c0d56e0b179115ca72a85b81ff637d909
