From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.materialyoucolor: 3.0.4 -> 3.1.2
Date: Thu, 26 Nov 2026 06:39:26 +0000
Message-ID: <592703.c7184647320@nixpkgs.nixlore.dev>
In-Reply-To: <592703@nixpkgs.nixlore.dev>
References: <592703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592703#issuecomment-7184647320
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126063926.6MKpXA5M7pq8OHPUSLqox3F8le1kYr5IlLgkqLNP_Qw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592703`
Commit: [`bbb13d5e45293052186602295bb69b27fc603441`](https://github.com/NixOS/nixpkgs/commit/bbb13d5e45293052186602295bb69b27fc603441) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbb13d5e45293052186602295bb69b27fc603441..pull/592703/head))
Merge: [`aa70158c601f27d90baf85a737147a101e9261f3`](https://github.com/NixOS/nixpkgs/commit/aa70158c601f27d90baf85a737147a101e9261f3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45756737311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vg05j9apb35chvv5nqch7q3qc0vsj2k-python3.13-materialyoucolor-3.1.0 \
  /nix/store/gk7247lldrdvv93kbg2zylryaq04sjv9-caelestia-cli-1.1.3 \
  /nix/store/wan8qc1p7saaypsrzsy6h702qw55h6i2-python3.14-materialyoucolor-3.1.0-dist \
  /nix/store/mj9vxafv3xg27ms99ly103jxzifhllla-sideband-2.3.0 \
  /nix/store/92ysg7abc3r2wqvhx23f5vqhqacrgp49-caelestia-shell-2.5.0 \
  /nix/store/dk41a5l4mjjrqfn4zahnk6vb196wai4d-caelestia-cli-1.1.3-dist \
  /nix/store/4msl5vfkiia855i2k9sj6ljp63kk4vb9-python3.13-materialyoucolor-3.1.0-dist \
  /nix/store/v6902pvwwijjbnn9i4vycmaqrhamzkkx-python3.14-kde-material-you-colors-2.2.0 \
  /nix/store/xzwn0l0wi6dj5jvmb6d3shvpbj25svha-python3.14-materialyoucolor-3.1.0 \
  /nix/store/k0vd1ynrcxyr0vsajjz643galnl07q0p-sideband-2.3.0-dist \
  /nix/store/wi4fhq3v33sjwa8mrlpnpz1khm3vrdr7-python3.14-kde-material-you-colors-2.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bj7j7l87fjabpprkacgzwcgdzpshilq7-caelestia-cli-1.1.3 \
  /nix/store/2mpcxp8sm305bd1xnavx3l69h8vbxrva-python3.14-kde-material-you-colors-2.2.0-dist \
  /nix/store/sz71022dfm0d871chf2w3xha1h7gh16v-python3.13-materialyoucolor-3.1.0-dist \
  /nix/store/9az75dpk8rj5cj804d743lb25r7yjxgb-python3.14-materialyoucolor-3.1.0-dist \
  /nix/store/lslh1phhxwhhqkgs9dbxw1ygnqba0aw5-caelestia-shell-2.5.0 \
  /nix/store/k1gbngwngbmysa8qph0ck9fyv3qw6pqx-python3.14-kde-material-you-colors-2.2.0 \
  /nix/store/xfa030z2bw6r827b479mn3dqllnfgz8y-python3.14-materialyoucolor-3.1.0 \
  /nix/store/pizq8adb2wblpm147l0mmkgdsbhz4nwb-sideband-2.3.0 \
  /nix/store/jhdrzx85586zna447jw5wmdbrlwfq0zy-sideband-2.3.0-dist \
  /nix/store/qxnkd1xqncnmqxywxccig1l94d2b59np-python3.13-materialyoucolor-3.1.0 \
  /nix/store/b1bm77yn8bs8rdar2d667gwj4nvn8zzk-caelestia-cli-1.1.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xi6f876h43mrpjh0xrwy779pl5s10km-python3.14-kde-material-you-colors-2.2.0-dist \
  /nix/store/243pzbg9db863nkh3vjy65rwccs7ppwv-python3.14-kde-material-you-colors-2.2.0 \
  /nix/store/gmvzhs9x6kcygbrgi0nkdqbcnm4m0k36-sideband-2.3.0 \
  /nix/store/6j8mfz3x0mdnbdhm5c9kr6br39zw0lxx-python3.13-materialyoucolor-3.1.0 \
  /nix/store/ns3ks24i5mz09kwc813zy4ca960mnbk4-sideband-2.3.0-dist \
  /nix/store/xmy5hsbw37v3w436mkjpf69nmnp1y1aw-python3.14-materialyoucolor-3.1.0 \
  /nix/store/rfjh8qa83bzpl0xwhjdn3dvbk3zhravs-python3.13-materialyoucolor-3.1.0-dist \
  /nix/store/r5gfd6cis9r56q28rjy746ipvhd2w7fp-python3.14-materialyoucolor-3.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- kde-material-you-colors
- python313Packages.materialyoucolor
- python314Packages.materialyoucolor
- caelestia-cli
- sideband
- caelestia-shell

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- kde-material-you-colors
- python313Packages.materialyoucolor
- python314Packages.materialyoucolor
- sideband
- caelestia-cli
- caelestia-shell

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- kde-material-you-colors
- python313Packages.materialyoucolor
- python314Packages.materialyoucolor
- sideband
