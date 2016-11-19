From: "JanBessai" <JanBessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pidgin-skypeweb: 1.2.1 -> 1.2.2
Date: Sat, 19 Nov 2016 17:23:31 +0000
Message-ID: <20559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20559
X-GitHub-Login: JanBessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version 1.2.1 is defunct.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


Update defunct version 1.2.1 to 1.2.2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20559
base-commit: eaf42722981f51bcb33b442290fbb4ab24f3039e
