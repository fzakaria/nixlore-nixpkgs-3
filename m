From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dux-*: 2.1.2 -> 2.2.0
Date: Fri, 18 Dec 2026 13:10:22 +0000
Message-ID: <604193.c7841333263@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193#issuecomment-7841333263
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218131022.AKV-JYvodvMqtNINCBfTSdNXkcpjL8h__bxTg7nTBQw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604193`
Commit: [`2f06354ba9fdc647c9c6b8bb5e6b33f6b035b2ec`](https://github.com/NixOS/nixpkgs/commit/2f06354ba9fdc647c9c6b8bb5e6b33f6b035b2ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f06354ba9fdc647c9c6b8bb5e6b33f6b035b2ec..pull/604193/head))
Merge: [`c32c263964269bdde00a27e44665266b4e6007a4`](https://github.com/NixOS/nixpkgs/commit/c32c263964269bdde00a27e44665266b4e6007a4)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50299267620/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/5pnmlnnpdxqpi2xg2navv2rnp9zr85r2-dux-calendar-2.2.0 \
  /nix/store/3mnq6ivc5v9ndb46py6r75adn5b2qzg4-dux-qt-runtime-0.4.86-debug \
  /nix/store/ddvpcd0a3csfbjhml88bmi3hbcqcnpj6-dux-greeter-2.2.0 \
  /nix/store/d5f4gkk2b2xwldr610pdygffwvyahz4v-dux-gop-2.2.0 \
  /nix/store/xh4dq2qxlwd956yi82d5sqr5xdj7r8i5-dux-shell-2.2.0 \
  /nix/store/2l69w3ndbm6fc90gfrs58s45mw0v0w5x-dux-files-2.2.0 \
  /nix/store/b84fcn702c3yr5i5javiygb737b788ma-dux-qt-runtime-0.4.86 \
  /nix/store/i7pf1jhm8wx06ag4agvla97cmyviqvh5-dux-search-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/dfrz9vaj8jqgj2w3k7v0yhwm0rrvx6cd-dux-greeter-2.2.0 \
  /nix/store/zjrzg15ard14kya2vq4irrhmskiv8s3h-dux-qt-runtime-0.4.86-debug \
  /nix/store/5n11mw9pxnkjaj0wzz9kgxl7s64m459q-dux-shell-2.2.0 \
  /nix/store/wq7y16wsj1921wf2gwwgmqv8s74cyy37-dux-gop-2.2.0 \
  /nix/store/y3v503kfbiyhz9araskhgp8adg2m4c4w-dux-search-2.2.0 \
  /nix/store/aq1kdbd4wyyzqcf87iazp87k3gdrsff9-dux-qt-runtime-0.4.86 \
  /nix/store/b6sfk14ca0lvzsqsmf697gqxsmi01flw-dux-files-2.2.0 \
  /nix/store/v02qmgxdmfg3djiyjm9g533q1gv53d0g-dux-calendar-2.2.0
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 7 packages built:

- dux-calendar
- dux-greeter
- dux-qt-runtime
- dux-search
- dux-shell
- dux-gop
- dux-files

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 7 packages built:

- dux-calendar
- dux-greeter
- dux-qt-runtime
- dux-search
- dux-gop
- dux-shell
- dux-files
