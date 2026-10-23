From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevelbar: 25.08 -> 26.12
Date: Fri, 23 Oct 2026 04:17:16 +0000
Message-ID: <557963.c6357254126@nixpkgs.nixlore.dev>
In-Reply-To: <557963@nixpkgs.nixlore.dev>
References: <557963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557963#issuecomment-6357254126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023041716.GD7IBJ2e0GFlQEyKfp-ObvXFfzinipjxLD_73nTykH4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557963`
Commit: [`638fc66b246a248800bd8a46a3b564265ecf2062`](https://github.com/NixOS/nixpkgs/commit/638fc66b246a248800bd8a46a3b564265ecf2062) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/638fc66b246a248800bd8a46a3b564265ecf2062..pull/557963/head))
Merge: [`9bc6016758d051d07e163fb1d74de37a47e5b740`](https://github.com/NixOS/nixpkgs/commit/9bc6016758d051d07e163fb1d74de37a47e5b740)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39899214658/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58kbilzzi3lapgcqbpgdz5vjn98kqv9x-bevelbar-26.08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dcy1skyvaccnhymckxnpxb7h97z51qr-bevelbar-26.08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bevelbar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bevelbar

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
