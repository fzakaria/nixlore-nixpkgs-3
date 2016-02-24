From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: disable http2 support on Darwin
Date: Wed, 24 Feb 2016 14:37:22 +0000
Message-ID: <13425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13425
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): NixOS amd64
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Temporary fix to unlock unstable.

Should fix https://hydra.nixos.org/build/32265403/nixlog/12

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13425
base-commit: bb7525a32cb217248d50b8a408919b5e400b348b
