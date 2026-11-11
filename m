From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: 0.0.4 -> 0.1.3
Date: Wed, 11 Nov 2026 10:53:26 +0000
Message-ID: <586524.c6793890056@nixpkgs.nixlore.dev>
In-Reply-To: <586524@nixpkgs.nixlore.dev>
References: <586524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586524#issuecomment-6793890056
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111105326.E0G1uPeTXEkrtuuE7hPj8OkexnI9bmlz4WYQCJACeAs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586524`
Commit: [`d3c1959c06850573df4051de847b789c9d424627`](https://github.com/NixOS/nixpkgs/commit/d3c1959c06850573df4051de847b789c9d424627) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3c1959c06850573df4051de847b789c9d424627..pull/586524/head))
Merge: [`407cc15c240f4763da983e82dab5d6c51e1fd378`](https://github.com/NixOS/nixpkgs/commit/407cc15c240f4763da983e82dab5d6c51e1fd378)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43006803249/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8hzypzz84xc6zm8xlaawgp5f0dwc226-inshellisense-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52imym7282315nzpn3na8w3lwpfz6018-inshellisense-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h31n72z0gcscd96ja8aczr92i405176j-inshellisense-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inshellisense

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- inshellisense
