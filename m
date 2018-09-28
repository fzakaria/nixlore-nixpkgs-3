From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git Annex has hash mismatch
Date: Fri, 28 Sep 2018 13:01:22 +0000
Message-ID: <47477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47477
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
fixed-output derivation produced path '/nix/store/awihg8qhbw5rgax5wavf3q2s93ikagj5-git-annex-6.20180926-src' with sha256 hash '09rhss1s6gxmqvb8k2l0f55mv38igyvikmm6d07zxkw6049q3maz' instead of the expected hash '1y56dlhx3azny5hzixn9x4kmzzpmakzyvw45qk8x4ffsc7jqq5bs'
cannot build derivation '/nix/store/vghmwpfrzsxapnyvwm7i2c1n6473z2rg-git-annex-6.20180926.drv': 1 dependencies couldn't be built
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.9, NixOS, 19.03.git.7df10f3 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(bart): `""`
 - channels(root): `"nixos-19.03pre153701.46651b82b87"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47477
