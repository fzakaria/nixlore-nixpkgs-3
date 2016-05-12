From: "thedebugger" <thedebugger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update datadog to 5.7.4
Date: Thu, 12 May 2016 05:55:08 +0000
Message-ID: <15400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15400
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [y] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [y] NixOS
  - [n] OS X
  - [n] Linux
- [y] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [y] Tested execution of all binary files (usually in `./result/bin/`)
- [y] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15400
base-commit: 15072e8986c7cae755e9793ccdd786132f869678
