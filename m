From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] samba: reduce closure size
Date: Sat, 27 Feb 2016 20:25:44 +0000
Message-ID: <13514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13514
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): NixOS, x86_64-linux.
- [x] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

This brings Samba 4 closure from 132M down to 56M. One issue is that I don't understand what `postFixup` does. Also I have only tested client side of things -- this definitely needs further testing!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13514
base-commit: 02c7d65bf9030147150e593edad5f3213c1886cd
