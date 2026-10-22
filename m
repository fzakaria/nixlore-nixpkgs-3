From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut: 5.1.5 -> 5.2.9
Date: Thu, 22 Oct 2026 07:23:13 +0000
Message-ID: <568298.c6335174998@nixpkgs.nixlore.dev>
In-Reply-To: <568298@nixpkgs.nixlore.dev>
References: <568298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568298#issuecomment-6335174998
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022072313.--JMuQX7-xb3Vq0yNMbrPCnxQYm7ZQXDWz1uLFHFe_k@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 568298`
Commit: [`f7e39cb02c7f7f28210e183db89d1fac6f2eef6b`](https://github.com/NixOS/nixpkgs/commit/f7e39cb02c7f7f28210e183db89d1fac6f2eef6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7e39cb02c7f7f28210e183db89d1fac6f2eef6b..pull/568298/head))
Merge: [`cb106d33b8ee7d2258b88ec59ba759adecc679fd`](https://github.com/NixOS/nixpkgs/commit/cb106d33b8ee7d2258b88ec59ba759adecc679fd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39738780287/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ka15a31g0z1k15caq4rxx6s7di7776zi-micronaut-5.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fa0185s1080yzhrwlrlz0sspljqnwr32-micronaut-5.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wl2ll2nj9mpv1cl04yw6dlq3vvsdxmmx-micronaut-5.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- micronaut

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- micronaut

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- micronaut
