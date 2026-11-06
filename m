From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: 0.1.4-unstable-2026-10-24 -> 0.1.11-unstable-2026-12-19
Date: Fri, 06 Nov 2026 00:57:20 +0000
Message-ID: <583809.c6673706240@nixpkgs.nixlore.dev>
In-Reply-To: <583809@nixpkgs.nixlore.dev>
References: <583809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583809#issuecomment-6673706240
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106005720.TAj0t_NlqfhuEdpVoVAzG-b_Sdhkm_4z2j-dyFH9aes@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583809`
Commit: [`bb6ae2332711eeaced3d17bbe6c89230695e4735`](https://github.com/NixOS/nixpkgs/commit/bb6ae2332711eeaced3d17bbe6c89230695e4735) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb6ae2332711eeaced3d17bbe6c89230695e4735..pull/583809/head))
Merge: [`3989eeec3b7e98eeedffddfd4ce59d7fcc894234`](https://github.com/NixOS/nixpkgs/commit/3989eeec3b7e98eeedffddfd4ce59d7fcc894234)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140057567/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6nmdr6dv8x0j7v0y7h7sk8hcgzr2f36v-lenovo-legion-module-0.1.5-unstable-2026-11-04 \
  /nix/store/1mxzln7sp91lmaaabx5xzlz70166y4h7-lenovo-legion-module-0.1.5-unstable-2026-11-04 \
  /nix/store/zg1y2wjvk7yynwz1jcq1pfjidnpb9k25-lenovo-legion-app-0.1.5-unstable-2026-11-04-dist \
  /nix/store/vdwn7jxy6is2rik7f7ai0ql3cl3f917b-lenovo-legion-module-0.1.5-unstable-2026-11-04 \
  /nix/store/ixbkbrzlj2rqmgdhz6vzd77fby5fhd0i-lenovo-legion-module-0.1.5-unstable-2026-11-04 \
  /nix/store/b54jv3b7v3naavpkgxw3gisdzl28j6l8-lenovo-legion-module-0.1.5-unstable-2026-11-04 \
  /nix/store/9k719zy1hk9mpxzbs0x3fcw7y2zx4893-lenovo-legion-module-0.1.5-unstable-2026-11-04 \
  /nix/store/zddndza7bwnbbf3mn7xmsn3fg0x0z8p5-lenovo-legion-module-0.1.5-unstable-2026-11-04 \
  /nix/store/bz474yx6hw2mwbw9276380izr2l7qy42-lenovo-legion-app-0.1.5-unstable-2026-11-04 \
  /nix/store/9h33w4axmj3w6k1hns310ngvanc3y5ax-lenovo-legion-module-0.1.5-unstable-2026-11-04
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_6_1.lenovo-legion-module

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_12.lenovo-legion-module
- linuxPackages.lenovo-legion-module (linuxKernel.packages.linux_6_18.lenovo-legion-module)
- linuxKernel.packages.linux_6_6.lenovo-legion-module
- linuxKernel.packages.linux_7_2.lenovo-legion-module
- linuxPackages_latest.lenovo-legion-module (linuxKernel.packages.linux_7_3.lenovo-legion-module)
- linuxPackages_xanmod.lenovo-legion-module (linuxKernel.packages.linux_xanmod.lenovo-legion-module)
- linuxPackages_xanmod_latest.lenovo-legion-module (linuxKernel.packages.linux_xanmod_latest.lenovo-legion-module, linuxPackages_xanmod_stable.lenovo-legion-module)
- linuxPackages_zen.lenovo-legion-module (linuxKernel.packages.linux_zen.lenovo-legion-module)
- lenovo-legion

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
