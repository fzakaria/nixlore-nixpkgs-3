From: "pajowu" <pajowu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] browserpass: init at 1.0.2
Date: Mon, 10 Apr 2017 18:10:48 +0000
Message-ID: <24803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24803
X-GitHub-Login: pajowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The browser-extension for pass (browserpass) needs a native component. That component is installed using this package. The Config-files are added to chrome and chromium with the `programs.browserpass` module.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [x] macOS
   - [x] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24803
base-commit: 6f3b15e3c159c18c9e2f4c10e397754097aed9f1
