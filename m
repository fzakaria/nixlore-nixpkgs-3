From: "cynic" <cynic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add/resilio sync
Date: Thu, 01 Jun 2017 18:00:06 +0000
Message-ID: <26303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26303
X-GitHub-Login: cynic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The btsync service and package are no longer supported upstream, and should be replaced by the resilio sync service and package (see issue #19436).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
(my apologies for the previous pull request against the incorrect branch!)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26303
base-commit: ecaef55b05543305e43e412d74830f4efd76f36b
