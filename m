From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lichess-bot: 2026.8.9.2 -> 2026.12.11.1
Date: Mon, 19 Oct 2026 11:12:15 +0000
Message-ID: <575725.c6265862961@nixpkgs.nixlore.dev>
In-Reply-To: <575725@nixpkgs.nixlore.dev>
References: <575725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575725#issuecomment-6265862961
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019111215.vazn75ovgA0sUPenwzKGREzEWu0dfDtC7DaMS92G70s@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575725`
Commit: [`c7fb4f9216c6c398cbf61ed04daecf5be4026820`](https://github.com/NixOS/nixpkgs/commit/c7fb4f9216c6c398cbf61ed04daecf5be4026820) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7fb4f9216c6c398cbf61ed04daecf5be4026820..pull/575725/head))
Merge: [`d9b53681f8f6fea69036bd7369974c14d48dc26f`](https://github.com/NixOS/nixpkgs/commit/d9b53681f8f6fea69036bd7369974c14d48dc26f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39241942807/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6y4sxsn6kgkb0fvpdlywd0v2nkbhxvd7-lichess-bot-2026.10.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a3ik883dnxxq8jq2a5k3w9xs2222cqjc-lichess-bot-2026.10.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m14zvkd0j6s33i28pp293np2n6691vad-lichess-bot-2026.10.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lichess-bot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lichess-bot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lichess-bot
