From: "andyli" <andyli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haxe: 3.2.1 -> 3.4.2
Date: Fri, 05 May 2017 16:57:48 +0000
Message-ID: <25538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25538
X-GitHub-Login: andyli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the haxe package from 3.2.1 to 3.4.2.
The Haxe changelog can be found at https://github.com/HaxeFoundation/haxe/blob/3.4.2/extra/CHANGES.txt

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25538
base-commit: ea929311bb5421bb77cd7c7da63be00737059e4b
