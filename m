From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sweethome3d: version compatible with master and 16.09
Date: Fri, 17 Feb 2017 18:01:37 +0000
Message-ID: <22909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22909
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As described in https://github.com/NixOS/nixpkgs/pull/22750, current version doesn't work on 16.09. This one should work on both 16.09 and master.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22909
base-commit: 73112a6e788a0f41190bcf3d3a2247c2fc17a1e8
