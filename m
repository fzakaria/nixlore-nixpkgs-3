From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wine-unstable: 1.9.3 -> 1.9.4
Date: Mon, 22 Feb 2016 22:52:07 +0000
Message-ID: <13382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13382
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): `Linux nitox 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux`, `16.03-pre-401d590a64736d3c (Emu)`.
- [ ] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

cc @abbradar 

---

winetricks: 20160109 -> 20160219
gecko: 2.40 -> 2.44

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13382
base-commit: 5d6d841d58890f94ed740daaf0a6dd9d2c7ccb2b
