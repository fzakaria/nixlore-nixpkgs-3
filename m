From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: 25.0.9 -> 26.0.2
Date: Mon, 16 Nov 2026 22:14:03 +0000
Message-ID: <589101.c6930979178@nixpkgs.nixlore.dev>
In-Reply-To: <589101@nixpkgs.nixlore.dev>
References: <589101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589101#issuecomment-6930979178
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116221403.d0jCRrzOLybkHOGcPeoU3c4QiU1rM8MmDE3E4fkbZXA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589101`
Commit: [`3eefe031355e28b71577c49aa9888ab2f6c8aec1`](https://github.com/NixOS/nixpkgs/commit/3eefe031355e28b71577c49aa9888ab2f6c8aec1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3eefe031355e28b71577c49aa9888ab2f6c8aec1..pull/589101/head))
Merge: [`b930e8b4074768caa66675b35a1ce7a235871715`](https://github.com/NixOS/nixpkgs/commit/b930e8b4074768caa66675b35a1ce7a235871715)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43962767189/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dgvmjbkcnqhk0isylfw5fwg081fi074-semantic-release-26.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6dhmmsir49did7cg0xbp7kxd0cb12ai-semantic-release-26.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- semantic-release

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- semantic-release
