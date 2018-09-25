From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cheroot python3 fix setup patch changed?
Date: Tue, 25 Sep 2018 13:56:06 +0000
Message-ID: <47320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47320
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
trying https://git.archlinux.org/svntogit/community.git/plain/trunk/cheroot-fix-setup-python3.patch?h=packages/python-cheroot
fixed-output derivation produced path '/mnt/home/sw/nix/store/ad4q6fzgzqwx4h3nbasgb0whm9w2rpfg-cheroot-fix-setup-python3.patch' with sha256 hash '0wy46ra8kb4rd9z1gy0xczhgpkqkf9r1gfs223lxl89c8a9l33b0' instead of the expected hash '1rlgz0qln536y00mfqlf0i9hz3f53id73wh47cg5q2vcsw1w2bpc'
```

### Steps to reproduce

Build python3.pkgs.cheroot.

The patch URL in pkgs/development/python-modules/cheroot/default.nix should maybe refer to a specific commit?
https://git.archlinux.org/svntogit/community.git/plain/trunk/cheroot-fix-setup-python3.patch?h=packages/python-cheroot

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47320
