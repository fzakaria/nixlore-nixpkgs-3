From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliyun-cli: 3.5.2 -> 3.7.0
Date: Fri, 06 Nov 2026 01:37:12 +0000
Message-ID: <583708.c6674435628@nixpkgs.nixlore.dev>
In-Reply-To: <583708@nixpkgs.nixlore.dev>
References: <583708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583708#issuecomment-6674435628
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106013712.qeF6JfAbCovUzHLZg-UJmWqD66B6YBg2qNg7n2Q0fbc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583708`
Commit: [`5b9add302f030ededd0a3d7afa4d7b83876bbca8`](https://github.com/NixOS/nixpkgs/commit/5b9add302f030ededd0a3d7afa4d7b83876bbca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b9add302f030ededd0a3d7afa4d7b83876bbca8..pull/583708/head))
Merge: [`ddc4ce4a7ac3875a4829c5c34c106868fe7bc685`](https://github.com/NixOS/nixpkgs/commit/ddc4ce4a7ac3875a4829c5c34c106868fe7bc685)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42143990695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xzi1rwwgaaaixjqvw1x44qf9kdsk827b-aliyun-cli-3.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/axvhgb19z69cznv0hhawhxxz2a4k370x-aliyun-cli-3.5.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ihcv38ai73x3938cmaisny6ssy2585mm-aliyun-cli-3.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aliyun-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aliyun-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aliyun-cli
