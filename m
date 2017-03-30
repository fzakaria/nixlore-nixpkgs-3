From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lambda-mod-zsh-theme: init at eceee68cf46bba9f7f42887c2128b48e8861e31b
Date: Thu, 30 Mar 2017 18:50:57 +0000
Message-ID: <24479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24479
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `lambda-mod-zsh-theme` is a simple ZSH theme I currently use on my laptop.
As I currently switch to a nix-based setup for ZSH, I need a nix package for that.

(see https://github.com/halfo/lambda-mod-zsh-theme/ and https://github.com/halfo/lambda-mod-zsh-theme/blob/master/LICENSE for License information)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24479
base-commit: 8130c350b2579b40d0d2b6adbcef4515747eeafc
