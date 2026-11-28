From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arxiv-latex-cleaner: 1.0.12 -> 1.4.4
Date: Sat, 28 Nov 2026 23:54:58 +0000
Message-ID: <594785.c7247747556@nixpkgs.nixlore.dev>
In-Reply-To: <594785@nixpkgs.nixlore.dev>
References: <594785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594785#issuecomment-7247747556
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128235458.5jASofuiU0u1NFfX9TZuPjlubF6eDFE5FInGnWaYZbM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594785`
Commit: [`b5a88ab169f96e60b586183853ff33ab564ac4cb`](https://github.com/NixOS/nixpkgs/commit/b5a88ab169f96e60b586183853ff33ab564ac4cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5a88ab169f96e60b586183853ff33ab564ac4cb..pull/594785/head))
Merge: [`8b11bd73e35f54a25cac110a3b03aa025d001003`](https://github.com/NixOS/nixpkgs/commit/8b11bd73e35f54a25cac110a3b03aa025d001003)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203600545/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a19wvn3jcd7c4c8b9pisa96kz04kj1qr-arxiv-latex-cleaner-1.4.2 \
  /nix/store/fyzg4kg8pf6yq79my6ayg7354whx4rrh-arxiv-latex-cleaner-1.4.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w692rq2s3ldr05d3qwlz1xzvbdk4cd3m-arxiv-latex-cleaner-1.4.2 \
  /nix/store/66l1pplfkvxhb6hk2l14mp12gjyagqz8-arxiv-latex-cleaner-1.4.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pyk5jjrfin154ajkyy27lc3kvxlx27lx-arxiv-latex-cleaner-1.4.2 \
  /nix/store/8h1vsgym5nzz10q9w9avcj3k6ahyrxya-arxiv-latex-cleaner-1.4.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arxiv-latex-cleaner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- arxiv-latex-cleaner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- arxiv-latex-cleaner
