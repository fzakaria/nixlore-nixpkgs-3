From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-secrets: 4.7.6 -> 4.7.12
Date: Sun, 25 Oct 2026 13:21:29 +0000
Message-ID: <531207.c6398172309@nixpkgs.nixlore.dev>
In-Reply-To: <531207@nixpkgs.nixlore.dev>
References: <531207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531207#issuecomment-6398172309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025132129.8NFBu719600mQNom1xk0Mb3qWr2nQpOT5BPpNptYlQo@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 531207`
Commit: [`624ce641c3bca3ee2e01de009b34a6ba56779de0`](https://github.com/NixOS/nixpkgs/commit/624ce641c3bca3ee2e01de009b34a6ba56779de0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/624ce641c3bca3ee2e01de009b34a6ba56779de0..pull/531207/head))
Merge: [`6944d9377b042522714c8a311e6602c794931133`](https://github.com/NixOS/nixpkgs/commit/6944d9377b042522714c8a311e6602c794931133)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40196935671/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vjfjvrfp9yvkkbh4qbwdjx03igpc8iy6-helm-secrets-4.7.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjiawcvf1c9fqw44kxbnjw7zqhhfdc0m-helm-secrets-4.7.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j81fmhishgbmghk1i10m7an280j70l4c-helm-secrets-4.7.9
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
