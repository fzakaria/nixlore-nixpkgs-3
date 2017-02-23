From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unifi: 5.2.9 -> 5.4.11
Date: Thu, 23 Feb 2017 08:31:58 +0000
Message-ID: <23101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23101
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Latest version of Unifi Controller. Newer hardware requires a later version than is currently in NixOS.

"You must download and install the UniFi v5.3.8+ Controller software in order to adopt the UAP-AC-M, UAP-AC-M-PRO, US-8, and US-8-60W."

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23101
base-commit: 8352e0b38c65a736219619d8821ad50f787e58d1
