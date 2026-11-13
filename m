From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-auditlog: 3.4.1 -> 3.4.3
Date: Fri, 13 Nov 2026 09:36:59 +0000
Message-ID: <587447.c6849363022@nixpkgs.nixlore.dev>
In-Reply-To: <587447@nixpkgs.nixlore.dev>
References: <587447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587447#issuecomment-6849363022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113093659.yCQv35U55mA9LwYarOGYiEPwqjjcCAT2uaGpfVfn-UI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587447`
Commit: [`39d76bd9c90be3d46ba567dd90d61c1e74118453`](https://github.com/NixOS/nixpkgs/commit/39d76bd9c90be3d46ba567dd90d61c1e74118453) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39d76bd9c90be3d46ba567dd90d61c1e74118453..pull/587447/head))
Merge: [`e814dec1cfe99391be3f1611d9f9ff026b67c0af`](https://github.com/NixOS/nixpkgs/commit/e814dec1cfe99391be3f1611d9f9ff026b67c0af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43384801996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ia1svb6ppwbwmnsxmhdp8m3w3kpy14l4-python3.13-django-auditlog-3.4.2-dist \
  /nix/store/0037kn969kmzbk5ndxzifqln8jvwvrpc-python3.13-django-auditlog-3.4.2 \
  /nix/store/5shkmsxjflgasb8qjih6npwmnk77zdwx-python3.14-django-auditlog-3.4.2-dist \
  /nix/store/p0mzrlzfa0yc1ciipkrnww9mw24frpbh-python3.14-django-auditlog-3.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y57alxjvdw9lv2lbpx2hbjwk8qprr0d4-python3.13-django-auditlog-3.4.2 \
  /nix/store/lbi1iw4lfdp5slwjvggx0bd6g4dsc5ga-python3.14-django-auditlog-3.4.2 \
  /nix/store/ark7bz9ylxrr3d4926x73hj4p8bd6w0k-python3.14-django-auditlog-3.4.2-dist \
  /nix/store/1k35xixdadzmmckds3bs1xjmakz2n6yf-python3.13-django-auditlog-3.4.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y3p04vsahwmbz1vc4wb2s7zkzikjz8gm-python3.14-django-auditlog-3.4.2-dist \
  /nix/store/c5ckrv4cx0bz7rmdzh872wm9w1gr5lmd-python3.13-django-auditlog-3.4.2 \
  /nix/store/lgwd9nlp7d3qyr8y4wip7i3mq38rixbc-python3.14-django-auditlog-3.4.2 \
  /nix/store/6nalw8ky3k6qblhbfhcxb8yfrvyss6sk-python3.13-django-auditlog-3.4.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- paperless-ngx

  :white_check_mark: 2 packages built:

- python314Packages.django-auditlog
- python313Packages.django-auditlog

---
### `aarch64-linux`

  :x: 1 package failed to build:

- paperless-ngx

  :white_check_mark: 2 packages built:

- python313Packages.django-auditlog
- python314Packages.django-auditlog

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- paperless-ngx

  :white_check_mark: 2 packages built:

- python313Packages.django-auditlog
- python314Packages.django-auditlog
