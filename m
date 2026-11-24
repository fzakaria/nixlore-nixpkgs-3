From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutorrent: 5.3.22 -> 5.3.29
Date: Tue, 24 Nov 2026 07:42:37 +0000
Message-ID: <591854.c7125285301@nixpkgs.nixlore.dev>
In-Reply-To: <591854@nixpkgs.nixlore.dev>
References: <591854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591854#issuecomment-7125285301
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124074237.dAqqByDUMGOB2OijfC6IggNKDzCBDTUcgPTVfYKOmnY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591854`
Commit: [`a8f0ad3276107849e90cb26d93c117abb144ea10`](https://github.com/NixOS/nixpkgs/commit/a8f0ad3276107849e90cb26d93c117abb144ea10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8f0ad3276107849e90cb26d93c117abb144ea10..pull/591854/head))
Merge: [`af9c7a13c8afbca0f3dc28c183d0ca59088efabc`](https://github.com/NixOS/nixpkgs/commit/af9c7a13c8afbca0f3dc28c183d0ca59088efabc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45348723182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhsvibwq8q38n45hr0ryzsa9j94ck7yl-rutorrent-5.3.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mpdfggvzk039kssxxk2a3054cwpnrwkz-rutorrent-5.3.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n5s7q16zf3mz35n5mhjf3jm65vjvn1zi-rutorrent-5.3.23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rutorrent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rutorrent
