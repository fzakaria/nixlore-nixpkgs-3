From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifsicle: 1.98 -> 1.100
Date: Thu, 26 Nov 2026 04:27:34 +0000
Message-ID: <592760.c7182613633@nixpkgs.nixlore.dev>
In-Reply-To: <592760@nixpkgs.nixlore.dev>
References: <592760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592760#issuecomment-7182613633
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126042734.xJtMCiSXNgTZQvq0zdnTUVaX9MRegLBvBFN_34zEoDA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592760`
Commit: [`4269cdbce4c217026daddebb18292216ed495fc8`](https://github.com/NixOS/nixpkgs/commit/4269cdbce4c217026daddebb18292216ed495fc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4269cdbce4c217026daddebb18292216ed495fc8..pull/592760/head))
Merge: [`5a4ad4182452253d363895be803cabd5d81389f3`](https://github.com/NixOS/nixpkgs/commit/5a4ad4182452253d363895be803cabd5d81389f3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45753918158/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns5y9b6hv20q4fnpq16slw65j02qcggn-mtPaint-3.50.14 \
  /nix/store/9kqgy3v1ds6xj6154i9qxjg9i42y9fs8-gifsicle-1.99 \
  /nix/store/1srfy8ly3396939vdq8ndg0jf1dqwvaz-discourse-2026.10.2 \
  /nix/store/a4m9kdks4nsz8rriww90f6vh8zz5ibbc-image_optim-0.31.4 \
  /nix/store/x085rhg7ffw4zw705c4zkjb7qqs0dj4v-discourse-2026.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hzsnmppy3i6f3sx7jlj2wwyj9kz1812-discourse-2026.10.2 \
  /nix/store/yph6y4j85x3inbb5x5a8amsia2grh3ql-mtPaint-3.50.14 \
  /nix/store/qvfzqq28alb9h6lhs2qww4p0nxvh51jf-gifsicle-1.99 \
  /nix/store/w0g26asb2kw936q8yy2gcmipjq5wvcsj-discourse-2026.10.2 \
  /nix/store/h09g5swcs52k636d1djygvx6jcjazagl-image_optim-0.31.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a0k8c95grdly3833rbkw04l0yp8dfrbn-image_optim-0.31.4 \
  /nix/store/mzvjysx73a0r57irmfmq7m3l5a594bbv-gifsicle-1.99
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gifsicle
- image_optim
- mtpaint
- discourse
- discourseAllPlugins

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- gifsicle
- image_optim
- mtpaint
- discourse
- discourseAllPlugins

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gifsicle
- image_optim
