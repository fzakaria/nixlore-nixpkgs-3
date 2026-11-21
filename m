From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddns-go: 6.17.8 -> 6.18.3
Date: Sat, 21 Nov 2026 22:14:58 +0000
Message-ID: <591357.c7070045595@nixpkgs.nixlore.dev>
In-Reply-To: <591357@nixpkgs.nixlore.dev>
References: <591357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591357#issuecomment-7070045595
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121221458.rU6vky8-xzIgq-upThn3bHdPotiCJcxeJM5YRwEcg5E@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591357`
Commit: [`01efb9007e47804eb92279bf4a75c01c26519096`](https://github.com/NixOS/nixpkgs/commit/01efb9007e47804eb92279bf4a75c01c26519096) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01efb9007e47804eb92279bf4a75c01c26519096..pull/591357/head))
Merge: [`a93d0346bb32caa88d111de94b6985b83b86cc01`](https://github.com/NixOS/nixpkgs/commit/a93d0346bb32caa88d111de94b6985b83b86cc01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954775403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0lj4a769pgv0a88jzxwn3mxxf9c2q7c-ddns-go-6.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4fymg1l61vyvv1vb4vd0hiiwgm5h0jq-ddns-go-6.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6zlkjyf79nfaqls1wm32x1as1vc7x6kb-ddns-go-6.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ddns-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ddns-go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ddns-go
