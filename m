From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubedb-cli: 0.66.0 -> 0.70.0
Date: Thu, 22 Oct 2026 05:46:35 +0000
Message-ID: <572892.c6333729904@nixpkgs.nixlore.dev>
In-Reply-To: <572892@nixpkgs.nixlore.dev>
References: <572892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572892#issuecomment-6333729904
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022054635.TB4n-HzG9vLrngYRONxF1ILgEduUxnobjxmQD2dPQvE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572892`
Commit: [`1216495272220b12c13d62d394c9155687c77a25`](https://github.com/NixOS/nixpkgs/commit/1216495272220b12c13d62d394c9155687c77a25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1216495272220b12c13d62d394c9155687c77a25..pull/572892/head))
Merge: [`01118dbe941f0f36be8db905b13709d01a067557`](https://github.com/NixOS/nixpkgs/commit/01118dbe941f0f36be8db905b13709d01a067557)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39445203090/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yrsvp1vshmxfsrcsx7bxgp8bxk6x2kj4-kubedb-cli-0.68.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7r2inqc10fggyd2s2b9jljjjcj7fl88-kubedb-cli-0.68.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbmc0n7fbgspyy3syv8fapg5xz0hqy00-kubedb-cli-0.68.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubedb-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubedb-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubedb-cli
