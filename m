From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.169.0 -> 2.18.0
Date: Wed, 21 Oct 2026 22:20:57 +0000
Message-ID: <567903.c6327825423@nixpkgs.nixlore.dev>
In-Reply-To: <567903@nixpkgs.nixlore.dev>
References: <567903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567903#issuecomment-6327825423
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021222057.c3x-rRKFQi7b7HYpfQJ29i3bQLawr05WsrWFV1i-1gI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567903`
Commit: [`f5ae739afba1f246190e4aeed3f569df9fd39460`](https://github.com/NixOS/nixpkgs/commit/f5ae739afba1f246190e4aeed3f569df9fd39460) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5ae739afba1f246190e4aeed3f569df9fd39460..pull/567903/head))
Merge: [`66d03e0e68554cbc6b84143369ad1a58a1c66ab9`](https://github.com/NixOS/nixpkgs/commit/66d03e0e68554cbc6b84143369ad1a58a1c66ab9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39685056750/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iz2myz5sw1yxbxif2w6i255bbrqgm5zr-doctl-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/74vskpr5fkyxhfzsgjb08fdxdm4f59ii-doctl-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- doctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- doctl

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- doctl
