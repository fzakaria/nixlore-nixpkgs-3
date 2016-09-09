From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix borgbackup dependency on lz4
Date: Fri, 09 Sep 2016 15:28:35 +0000
Message-ID: <18469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18469
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fails to build, [per hydra log](http://hydra.nixos.org/build/40146404/log/raw), pretty clearly as a consequence of NixOS/nixpkgs@b87d5abafd8e77669f69470ee17f47e8464d3370
###### Things done
- [X] Tested using sandboxing
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC @nckx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18469
base-commit: 81b643edbe5213b6768bce97ae412a1889323a4e
