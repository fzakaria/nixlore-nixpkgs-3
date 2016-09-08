From: "mattbillenstein" <mattbillenstein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nginx module: update statsd, develkit, rtmp
Date: Thu, 08 Sep 2016 23:04:44 +0000
Message-ID: <18449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18449
X-GitHub-Login: mattbillenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

nginx statsd module doesn't build, the zebrafishlabs github repo seems dead -- switch to a working one

update ngx_devel_kit and rtmp to fix mainline build
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [X] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18449
base-commit: 515bc7cda2a58c23cefb2bb5c68a0503e764704f
