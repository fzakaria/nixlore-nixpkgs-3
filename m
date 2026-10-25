From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgbinder: 1.1.45 -> 1.1.57
Date: Sun, 25 Oct 2026 05:12:56 +0000
Message-ID: <525556.c6393796223@nixpkgs.nixlore.dev>
In-Reply-To: <525556@nixpkgs.nixlore.dev>
References: <525556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525556#issuecomment-6393796223
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025051256.XIK4emtCaQfJ-r0VxT6A3aNZht7VGd3gMvXSmLSew_Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 525556`
Commit: [`f18e8198e2dd79b375592f11f83622a497bff049`](https://github.com/NixOS/nixpkgs/commit/f18e8198e2dd79b375592f11f83622a497bff049) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f18e8198e2dd79b375592f11f83622a497bff049..pull/525556/head))
Merge: [`2aee4fbc7e389ea73aba5759c00d02a961a7fa92`](https://github.com/NixOS/nixpkgs/commit/2aee4fbc7e389ea73aba5759c00d02a961a7fa92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40163893115/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0mgx8nji5yrq4l8ih6r1099laj2b9llx-lomiri-session-0.4 \
  /nix/store/w7027fniw33g3bv197pm7c1qmi21yshk-hfd-service-0.2.4 \
  /nix/store/pimj77ydj6rr586jz258n82x6w44g8fc-libgbinder-1.1.54-dev \
  /nix/store/dcc85rm1b79h0mylaac8rg5aj3633yi0-waydroid-1.6.3 \
  /nix/store/janiq1hscrdndwac12v6yjr436818ypn-lomiri-0.6.2 \
  /nix/store/b2nwhzr32aif919fvqj9sx49nnci55yj-waydroid-1.6.3 \
  /nix/store/g0blpzwcsvlfhapnsm6kijxddb5dgg6a-python3.13-gbinder-python-1.3.1 \
  /nix/store/v0m9c0ddgqpl72fpbhxc5drzsiwycnky-libgbinder-1.1.54 \
  /nix/store/0n4cakavas4i0xn3slcpyjzbcnpp38g6-python3.14-gbinder-python-1.3.1 \
  /nix/store/pba5r7wkxnkyybycf7byxkf1llxdfnir-python3.14-gbinder-python-1.3.1-dist \
  /nix/store/kjjxkfw5k60g7wfkjg0jzc7ljlhzigrq-python3.13-gbinder-python-1.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ikkddg7wfgmbj38kr6s6z2s9hvvd1yp-libgbinder-1.1.54 \
  /nix/store/85phcsbcc6l739nb12kw70bq4d78ma47-waydroid-1.6.3 \
  /nix/store/djmc46c3rd3rd5fxnbaapnhb71s69877-libgbinder-1.1.54-dev \
  /nix/store/ci1flx0w4f0pi8qwpxy2hcapn8if7941-lomiri-session-0.4 \
  /nix/store/80gp27kb2y45by15bkzjmm81ak15kw13-python3.14-gbinder-python-1.3.1-dist \
  /nix/store/gn2djiszi51x0brp6c3dv9hah5kj5imp-waydroid-1.6.3 \
  /nix/store/h43gyws36bnkvq47r58hw6jklxh9q6ym-python3.13-gbinder-python-1.3.1-dist \
  /nix/store/8rn4fhazz2p93rfdljppfkq9vff5fbsy-hfd-service-0.2.4 \
  /nix/store/l17cwv665hf5lxbcjr5cd2d9znpkarrm-python3.14-gbinder-python-1.3.1 \
  /nix/store/qlg8gc8a6gvj839vxzmp6lfjaaa0hgcx-python3.13-gbinder-python-1.3.1 \
  /nix/store/64i4mrbymj132ibdzm0zql9j130v0i47-lomiri-0.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- libgbinder
- lomiri.hfd-service
- python313Packages.gbinder-python
- python314Packages.gbinder-python
- waydroid
- waydroid-nftables
- lomiri.lomiri
- lomiri.lomiri-session

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- libgbinder
- lomiri.hfd-service
- python313Packages.gbinder-python
- python314Packages.gbinder-python
- waydroid
- waydroid-nftables
- lomiri.lomiri
- lomiri.lomiri-session
