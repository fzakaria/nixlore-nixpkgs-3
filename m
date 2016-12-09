From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubygems: 2.6.6 -> 2.6.8
Date: Fri, 09 Dec 2016 21:39:37 +0000
Message-ID: <21028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21028
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update rubygems to latest version. This is the version of rubygems that comes with the official ruby 2.3.3 docker image.

(This version includes https://github.com/rubygems/rubygems/pull/1683 which fixes `gem install --user`.)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21028
base-commit: e889e62a83432d536d15bd86f8a98451b9ef1155
