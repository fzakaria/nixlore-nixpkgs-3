From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-tmff2: 0.83-unstable-2026-08-09 -> 0.83-unstable-2026-12-22
Date: Fri, 23 Oct 2026 10:05:06 +0000
Message-ID: <554088.c6362439792@nixpkgs.nixlore.dev>
In-Reply-To: <554088@nixpkgs.nixlore.dev>
References: <554088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554088#issuecomment-6362439792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023100506.yVygcCWgkKN3nrt8NxfZUgaTQ9aN2IZOxOPACkBt1Ko@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554088`
Commit: [`51c7c389ba3977918d304750f815924684f6aa45`](https://github.com/NixOS/nixpkgs/commit/51c7c389ba3977918d304750f815924684f6aa45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51c7c389ba3977918d304750f815924684f6aa45..pull/554088/head))
Merge: [`1ea78ac26b7aa9b1c2ae609322d8d1dd0d9a88b9`](https://github.com/NixOS/nixpkgs/commit/1ea78ac26b7aa9b1c2ae609322d8d1dd0d9a88b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39935397826/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nx37rkn8zrj75v9fb162sha1irnflii6-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/vazykdqmxsr580js3616vyj6r7w1qbwl-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/ixl2vmq4z8ydyilfc9l43rm98n06k63l-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/hr7ns8whzb7dqjwmqa26cb8rf14cn01p-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/8ddngmdldvspz2y5l0l28wg62fnbhi5m-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/9kqykzlfalb14xl38s4j9cncliy0cfd8-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/d7fq0asppd59xlhaig9vv2lfmvid99j2-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/ddm2bmmlln403k3zdkm9d855lrzmsgbj-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/5jxivx2fnas60yzjkxyn9bg6y7bxy1lg-hid-tmff2-0.83-unstable-2026-08-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnbwllszck3sk27fsihd818ah7jn66h3-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/5l9lb2vmnif11jm79kzm3nqrxk2208nq-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/qd7nm56r1k57lhphjxqwk7hkbh7vgxdg-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/schl0rxnmp7cvn4wbs7siigmjqc6pxma-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/6yjjlp2cknjkkm603yk959hmnjj6njz8-hid-tmff2-0.83-unstable-2026-08-25 \
  /nix/store/x6mc1aqndp5flfj7p3c3959jd0kqdn5q-hid-tmff2-0.83-unstable-2026-08-25
```
---
### `x86_64-linux`

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.hid-tmff2
- linuxKernel.packages.linux_5_15.hid-tmff2
- linuxKernel.packages.linux_7_1.hid-tmff2

  :white_check_mark: 9 packages built:

- linuxPackages.hid-tmff2 (linuxKernel.packages.linux_6_18.hid-tmff2)
- linuxKernel.packages.linux_6_1.hid-tmff2
- linuxKernel.packages.linux_6_6.hid-tmff2
- linuxKernel.packages.linux_6_12.hid-tmff2
- linuxPackages_xanmod.hid-tmff2 (linuxKernel.packages.linux_xanmod.hid-tmff2)
- linuxPackages_xanmod_stable.hid-tmff2 (linuxKernel.packages.linux_xanmod_latest.hid-tmff2, linuxPackages_xanmod_latest.hid-tmff2)
- linuxKernel.packages.linux_7_2.hid-tmff2
- linuxPackages_zen.hid-tmff2 (linuxKernel.packages.linux_zen.hid-tmff2)
- linuxPackages_latest.hid-tmff2

---
### `aarch64-linux`

  :fast_forward: 3 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.hid-tmff2
- linuxKernel.packages.linux_5_15.hid-tmff2
- linuxKernel.packages.linux_7_1.hid-tmff2

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_6_12.hid-tmff2
- linuxKernel.packages.linux_6_1.hid-tmff2
- linuxPackages.hid-tmff2 (linuxKernel.packages.linux_6_18.hid-tmff2)
- linuxKernel.packages.linux_6_6.hid-tmff2
- linuxKernel.packages.linux_7_2.hid-tmff2
- linuxPackages_latest.hid-tmff2

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
