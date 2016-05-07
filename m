From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freerdpUnstable: 1.2.0-beta1+andoid7 -> git master
Date: Sat, 07 May 2016 15:16:23 +0000
Message-ID: <15290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15290
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

FreeRDP's git master branch has seen many improvements, specifically in
respects to terminal server gateway support which has been very limited
in previous versions. Also, the release cycle seems to be very slow
which makes it difficult to get the newest features and fixes.

Built and tested locally (tested gateway support too which finally works)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15290
base-commit: 24b046ce0534f3878ef2647dfbdcc0aa2ae5f80c
