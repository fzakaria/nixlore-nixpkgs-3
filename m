From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storj-uplink: 1.153.2 -> 1.168.0
Date: Sun, 25 Oct 2026 06:00:55 +0000
Message-ID: <565589.c6394174653@nixpkgs.nixlore.dev>
In-Reply-To: <565589@nixpkgs.nixlore.dev>
References: <565589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565589#issuecomment-6394174653
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025060055.rhC9VR-Z6Cmxy7pmetNdj9iTdKoUwg6I4yJmTjFToRA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565589`
Commit: [`14a14c9f336341a26e175a3e06a0af04052ea76e`](https://github.com/NixOS/nixpkgs/commit/14a14c9f336341a26e175a3e06a0af04052ea76e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14a14c9f336341a26e175a3e06a0af04052ea76e..pull/565589/head))
Merge: [`1174b91c480fe6d2e119d6abe39b7779ae66e5c1`](https://github.com/NixOS/nixpkgs/commit/1174b91c480fe6d2e119d6abe39b7779ae66e5c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40167171759/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bpwkd26r1bplvahsijf7jj03mbik5skm-storj-uplink-1.165.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wilvqx2cv9l54xbi6p78fqk44hn69q1l-storj-uplink-1.165.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1csd86d5z8zyjj6f7fyawxb3alzb5qvg-storj-uplink-1.165.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- storj-uplink

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- storj-uplink
