From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katriawm: 26.08 -> 26.12
Date: Thu, 12 Nov 2026 16:11:20 +0000
Message-ID: <587037.c6828970282@nixpkgs.nixlore.dev>
In-Reply-To: <587037@nixpkgs.nixlore.dev>
References: <587037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587037#issuecomment-6828970282
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112161120.RTPvIats9SfQUD8jYcQuami1Pv9utmV21OOvHYHm9N0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587037`
Commit: [`9ab60022119ab851e115e1565180b56c9e444cd0`](https://github.com/NixOS/nixpkgs/commit/9ab60022119ab851e115e1565180b56c9e444cd0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ab60022119ab851e115e1565180b56c9e444cd0..pull/587037/head))
Merge: [`910835974d6d9ddb9dd21c286cf2e91a759f1e48`](https://github.com/NixOS/nixpkgs/commit/910835974d6d9ddb9dd21c286cf2e91a759f1e48)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43254387254/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jkv46w2pbsmd20mr4pap51y0pv8z5xl-katriawm-26.11-man \
  /nix/store/xxl3zkc6dcf2158gay8zdr86z2gijhww-katriawm-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xmc3lx8wcq7kav3cdf1rfgfgz8y01l72-katriawm-26.11 \
  /nix/store/sh2sspf576jd1xarjcprqwifnzkzdffd-katriawm-26.11-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f36hfnzzy7x68f0lp4ga7pyphql302z9-katriawm-26.11 \
  /nix/store/z1xkmpgrgha4x8df3k8mnzvii5pryp1p-katriawm-26.11-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- katriawm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- katriawm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- katriawm
