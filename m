From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allo: init at 1.2.5
Date: Sun, 29 Nov 2026 15:52:37 +0000
Message-ID: <595086.c7258437360@nixpkgs.nixlore.dev>
In-Reply-To: <595086@nixpkgs.nixlore.dev>
References: <595086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595086#issuecomment-7258437360
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129155237.0t00vFM9x0BLkxZF0DcHjTz-fUrNeJBTkhSHNv6PQys@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595086`
Commit: [`6fafa37d550a00a0b22d0cf51a870d4701457355`](https://github.com/NixOS/nixpkgs/commit/6fafa37d550a00a0b22d0cf51a870d4701457355) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fafa37d550a00a0b22d0cf51a870d4701457355..pull/595086/head))
Merge: [`2c1633f1f990f71d4f38ebd5d27f8edba3612225`](https://github.com/NixOS/nixpkgs/commit/2c1633f1f990f71d4f38ebd5d27f8edba3612225)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46279823694/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/w99fkb4nhv9684nf07w3dm67xdia3cfh-allo-1.1.1-webfont \
  /nix/store/q72x4k5msfijixz3c03by9bdwssppah0-allo-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/2b7kjf4yry5hcizb4z22dxa03j88jymi-allo-1.1.1 \
  /nix/store/6gixrll6rqblqsjkj7y4aiqz2p4fy7s2-allo-1.1.1-webfont
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/xqyd3rpn0ngdzv0ns3bff5arbvn538bc-allo-1.1.1 \
  /nix/store/b7799y2610ks8j7r3mrb0pw4yp19b2q2-allo-1.1.1-webfont
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- allo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- allo

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- allo
