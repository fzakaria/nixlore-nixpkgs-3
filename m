From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ansicolor: init at 0.2.4
Date: Sun, 05 Feb 2017 11:02:43 +0000
Message-ID: <22462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22462
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New library, not previously in nixpkgs
Needed dependency for vim-vint, [which I'll post a PR for after this one goes through](https://github.com/andsild/nixpkgs/commit/004f7acbb0ca757995cb21adc6bd0002980c4570). I have verified that vim-vint, which depends on ansicolor, works on my local computer.



~~The tests for ansicolor do not work in the nix installer. I'm not sure how to fix it and I didn't get a response on the IRC channel. Hoping someone here can help me or point me to the right direction. Otherwise, seems like a lot pythonpackages in nixpkgs suppress tests anyway?~~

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
GitHub: https://github.com/NixOS/nixpkgs/pull/22462
base-commit: c226a93a9effa2ee1d5eb0fb1aa22befa78192fc
