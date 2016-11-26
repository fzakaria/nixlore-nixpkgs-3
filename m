From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyload: add send2trash as dep
Date: Sat, 26 Nov 2016 15:23:01 +0000
Message-ID: <20733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20733
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Support more functionality of pyload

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


With this pyload is able to move compressed files into trash after unpacking them

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20733
base-commit: 376973a1bb6f57a4fee893174083b4e9f9d70c1d
