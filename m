From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sift: init at 0.8.0
Date: Sat, 25 Jun 2016 18:13:21 +0000
Message-ID: <16500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16500
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I use sift as my primary search tool.  Personally, it is a joy to use and I find it as fast or faster than `git grep` in a lot of cases.  It also supports tons of features like easy file-type listings and so on.  Learn more at the site: https://sift-tool.org/
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

sift is a fast and powerful alternative to grep.

https://sift-tool.org

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16500
base-commit: f1683ee7efaa73beee57c44a81f236f700a9b7eb
