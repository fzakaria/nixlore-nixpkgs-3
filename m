From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-oslogin: 20260214.00 -> 20261216.00
Date: Sat, 24 Oct 2026 22:12:27 +0000
Message-ID: <562172.c6390178274@nixpkgs.nixlore.dev>
In-Reply-To: <562172@nixpkgs.nixlore.dev>
References: <562172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562172#issuecomment-6390178274
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024221227.huXfowIRHQRfW7dw-bFdo_hiHgzPHWKjtKGO45ExGwQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562172`
Commit: [`aeca7f83e9533ee42b7c0ab142ade2344812a298`](https://github.com/NixOS/nixpkgs/commit/aeca7f83e9533ee42b7c0ab142ade2344812a298) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeca7f83e9533ee42b7c0ab142ade2344812a298..pull/562172/head))
Merge: [`90824622260bc2da9ec3c809b52aff591ffa4199`](https://github.com/NixOS/nixpkgs/commit/90824622260bc2da9ec3c809b52aff591ffa4199)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137273199/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62ppg33a9bl1y9fj6f9y2nshmbb518v6-google-guest-oslogin-20261021.00
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zvmpl37cnnzmbhkikyzym4vg8nffc4i-guest-agent-20230821.00 \
  /nix/store/ygkr049ry9yy7pypdqr5fri56j9s2sq6-google-guest-oslogin-20261021.00
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- google-guest-agent

  :white_check_mark: 1 package built:

- google-guest-oslogin

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- google-guest-oslogin
- google-guest-agent
