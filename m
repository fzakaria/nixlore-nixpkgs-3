From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: 1.8.0 -> 1.10.0
Date: Tue, 17 Nov 2026 01:42:35 +0000
Message-ID: <588737.c6935243108@nixpkgs.nixlore.dev>
In-Reply-To: <588737@nixpkgs.nixlore.dev>
References: <588737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588737#issuecomment-6935243108
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117014235.VT-MgeJh2An1c9j-lYdtlPIVEGNwBxil2EURbsrorSg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588737`
Commit: [`29ead6de8208edecae2f89dc52024184c94b1cd0`](https://github.com/NixOS/nixpkgs/commit/29ead6de8208edecae2f89dc52024184c94b1cd0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29ead6de8208edecae2f89dc52024184c94b1cd0..pull/588737/head))
Merge: [`7c23d49053f4af8ce43ffb01f896d2340be548f7`](https://github.com/NixOS/nixpkgs/commit/7c23d49053f4af8ce43ffb01f896d2340be548f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43980386894/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/09p44mp28f9mw69vxl5ypd6rasrkpc0v-helmfile-1.8.4 \
  /nix/store/i3yshh7bx32wbzj61pcgpkldmj2yi1rk-helmfile-1.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4525ly1rnddhbyk0wxgs8v1xm9mvipk7-helmfile-1.8.4 \
  /nix/store/hbgmkqpb59knrlm3cn4d969mfp156vmw-helmfile-1.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nj8mdg54xz23pqkpyxazb59jlxwvk62c-helmfile-1.8.4 \
  /nix/store/xb7nfjmgdbw4rmsm2nw1rsdsb2sypf6p-helmfile-1.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- helmfile-wrapped
- helmfile

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- helmfile-wrapped
- helmfile

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- helmfile
- helmfile-wrapped
