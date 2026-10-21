From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keychain: 3.0.4 -> 3.0.11
Date: Wed, 21 Oct 2026 20:25:02 +0000
Message-ID: <568236.c6325766055@nixpkgs.nixlore.dev>
In-Reply-To: <568236@nixpkgs.nixlore.dev>
References: <568236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568236#issuecomment-6325766055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021202502.X5roxehqcg50cNRLrdfeDdPU3BtlhF52uZ5E208tE9U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568236`
Commit: [`67971c4f1c5b9aca2131b6bdb54abdebd6a43cc8`](https://github.com/NixOS/nixpkgs/commit/67971c4f1c5b9aca2131b6bdb54abdebd6a43cc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67971c4f1c5b9aca2131b6bdb54abdebd6a43cc8..pull/568236/head))
Merge: [`92313868a5779ad1610ed90fa6c269f8f6ef7bb0`](https://github.com/NixOS/nixpkgs/commit/92313868a5779ad1610ed90fa6c269f8f6ef7bb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39669436790/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klxsm7yl4nyfxlhyb1rbnz8c5hcrsznx-keychain-3.0.7-dist \
  /nix/store/s6l6kz55wlvcfbmnbsr11a56klraghjg-keychain-3.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzzk8d36k4yc8yznvnwzblxmlmd2pzrv-keychain-3.0.7-dist \
  /nix/store/gixz65ssv7ck989h28i2566j8ggzrdkb-keychain-3.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mcp82kxnfgbs9dbbrsrchr8ard2sccp-keychain-3.0.7-dist \
  /nix/store/lg26gs0y4v6jjvm1yf30y6qshmn3hj0n-keychain-3.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keychain

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keychain

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- keychain
