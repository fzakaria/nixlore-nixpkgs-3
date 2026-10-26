From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-secrets: 4.7.6 -> 4.7.12
Date: Mon, 26 Oct 2026 21:27:16 +0000
Message-ID: <531207.c6427745209@nixpkgs.nixlore.dev>
In-Reply-To: <531207@nixpkgs.nixlore.dev>
References: <531207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531207#issuecomment-6427745209
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026212716.-NWkzm6yNdlO-gkqivn906n8pIus34ynqn80iBcB7To@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 531207`
Commit: [`342362a5f30096765359600da4700c3d1fe00c2d`](https://github.com/NixOS/nixpkgs/commit/342362a5f30096765359600da4700c3d1fe00c2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/342362a5f30096765359600da4700c3d1fe00c2d..pull/531207/head))
Merge: [`14457736bc24c2d727db2809746b1d595a98c48f`](https://github.com/NixOS/nixpkgs/commit/14457736bc24c2d727db2809746b1d595a98c48f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40403865497/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qg25n41i9r2mpsd8d5lnjnlxscx7m1wy-helm-secrets-4.7.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7f58k4v2zlg51703aa5lc0d309p346j-helm-secrets-4.7.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg1clpqfa8775b5861dha442mm2bjycr-helm-secrets-4.7.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-secrets

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-secrets

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-secrets
