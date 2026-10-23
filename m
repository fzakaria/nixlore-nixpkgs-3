From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sql-proxy: 2.25.3 -> 2.28.4
Date: Fri, 23 Oct 2026 02:05:58 +0000
Message-ID: <559686.c6355648821@nixpkgs.nixlore.dev>
In-Reply-To: <559686@nixpkgs.nixlore.dev>
References: <559686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559686#issuecomment-6355648821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023020558.F_p9QWMLY42vG-Ja1k3O-PS8oV3v_JqpIshYewM5_8s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559686`
Commit: [`979100634ba3d19a28f97e0bbc2ab60086a524a5`](https://github.com/NixOS/nixpkgs/commit/979100634ba3d19a28f97e0bbc2ab60086a524a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/979100634ba3d19a28f97e0bbc2ab60086a524a5..pull/559686/head))
Merge: [`bba9ec0d1edef8fbb07cceb1d974185ec6beb3e4`](https://github.com/NixOS/nixpkgs/commit/bba9ec0d1edef8fbb07cceb1d974185ec6beb3e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39887278339/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i166n198g5fqfxlxqsbwvcdjyi20sikr-google-cloud-sql-proxy-2.26.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9pj77k0sdj70x44lai7icmabfsh0chy-google-cloud-sql-proxy-2.26.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grflq2q0glx8vbfdkr8rbj50v7xjjbcl-google-cloud-sql-proxy-2.26.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- google-cloud-sql-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- google-cloud-sql-proxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- google-cloud-sql-proxy
