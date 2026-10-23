From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 7.18 -> 7.25
Date: Fri, 23 Oct 2026 02:17:37 +0000
Message-ID: <559396.c6355797776@nixpkgs.nixlore.dev>
In-Reply-To: <559396@nixpkgs.nixlore.dev>
References: <559396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559396#issuecomment-6355797776
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023021737.Dmm6FD6vCV_EK_oJBbziHthG2ilZSN5izSrIZfC8FHg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559396`
Commit: [`59cc6ce95950188db81c62b636f6f442b6f7c36d`](https://github.com/NixOS/nixpkgs/commit/59cc6ce95950188db81c62b636f6f442b6f7c36d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59cc6ce95950188db81c62b636f6f442b6f7c36d..pull/559396/head))
Merge: [`8df2c9e846b4ef861a65b5374370a25d8b08ad8f`](https://github.com/NixOS/nixpkgs/commit/8df2c9e846b4ef861a65b5374370a25d8b08ad8f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39888451427/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kbpbb4xs6pv2cgcqc1b46qccl61a4k1r-byobu-7.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0gdf8fxmxn9lh67vicl0i57j74prgjg-byobu-7.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cj9lp12ksjm15l25s4lacr9g21ws32qh-byobu-7.21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- byobu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- byobu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- byobu
