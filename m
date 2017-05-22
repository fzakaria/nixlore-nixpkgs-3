From: "frontsideair" <frontsideair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flow: 0.42.0 -> 0.46.0
Date: Mon, 22 May 2017 12:54:57 +0000
Message-ID: <25989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25989
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New upstream release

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
This wouldn't build on OCaml 4.02 and required some more packages. I don't know any OCaml so I used any hint I found on the error messages until it compiled. Feel free to change anything that doesn't make sense.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25989
base-commit: 3b44cd731c81420810659cc3b254389562cbe505
