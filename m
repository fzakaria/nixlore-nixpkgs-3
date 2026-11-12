From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.21.2 -> 1.23.2
Date: Thu, 12 Nov 2026 18:47:38 +0000
Message-ID: <586940.c6832788721@nixpkgs.nixlore.dev>
In-Reply-To: <586940@nixpkgs.nixlore.dev>
References: <586940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586940#issuecomment-6832788721
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112184738.VKyKq6Yx7Z8BOm7JidaksRcYGwMaM0pR96SsQtbS7rc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586940`
Commit: [`7ef06f53015ed69bf5d6fec0a6c54d012d37ae1f`](https://github.com/NixOS/nixpkgs/commit/7ef06f53015ed69bf5d6fec0a6c54d012d37ae1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ef06f53015ed69bf5d6fec0a6c54d012d37ae1f..pull/586940/head))
Merge: [`47e715238a5a92f85a7daf111c314428900bcb5f`](https://github.com/NixOS/nixpkgs/commit/47e715238a5a92f85a7daf111c314428900bcb5f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43273213508/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fcdw2pgyvrj6h2d5m21skbhmyn9km59h-matrix-authentication-service-1.28.0 \
  /nix/store/5xian8z96yzvwad3j6d1wwsn3kf4y8w2-open-policy-agent-1.22.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l8m1bhhbqhpv14ifsdmi0f0zssqr1wxq-open-policy-agent-1.22.3 \
  /nix/store/r9ww7xh7s0873sm5hg395xv9sk0msdpk-matrix-authentication-service-1.28.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7sq6qsc7hv3jbgpga6wix4kqymj3ry1a-open-policy-agent-1.22.3 \
  /nix/store/y805f4kw900q6qrhd47rmdam9h5ilawl-matrix-authentication-service-1.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- open-policy-agent
- matrix-authentication-service

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- open-policy-agent
- matrix-authentication-service

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- open-policy-agent
