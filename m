From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-moegirl: 20260911 -> 20261211
Date: Sun, 25 Oct 2026 07:03:33 +0000
Message-ID: <578450.c6394671847@nixpkgs.nixlore.dev>
In-Reply-To: <578450@nixpkgs.nixlore.dev>
References: <578450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578450#issuecomment-6394671847
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025070333.hBtFMKANZKZlDdhMJ9NHLdnVlVNt8B0y9eLgGPvBAes@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578450`
Commit: [`1a06270587b29dcde7327a0e6643c11b7b633c2f`](https://github.com/NixOS/nixpkgs/commit/1a06270587b29dcde7327a0e6643c11b7b633c2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a06270587b29dcde7327a0e6643c11b7b633c2f..pull/578450/head))
Merge: [`5d0d3d462da6d38a86274945b13496e3dfaa5c82`](https://github.com/NixOS/nixpkgs/commit/5d0d3d462da6d38a86274945b13496e3dfaa5c82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40170695351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47cdvf56bk9kpkqxy2fkjqp3rw5fw01j-rime-moegirl-20261024
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpgja3cfpip4a12ql48ziy6lzlh5k36m-rime-moegirl-20261024
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dkqg7hqw09i886vsilnj4wcy5wziwhb-rime-moegirl-20261024
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rime-moegirl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rime-moegirl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rime-moegirl
