From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Tue, 22 Dec 2026 16:24:29 +0000
Message-ID: <605735.c7958653610@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#issuecomment-7958653610
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605735`
Commit: [`5a40f543eed3fb98568d99fc4238051f27491a53`](https://github.com/NixOS/nixpkgs/commit/5a40f543eed3fb98568d99fc4238051f27491a53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a40f543eed3fb98568d99fc4238051f27491a53..pull/605735/head))
Merge: [`e3669950665a944871fcccab0b2a9d305bc74d4e`](https://github.com/NixOS/nixpkgs/commit/e3669950665a944871fcccab0b2a9d305bc74d4e)

Triggered by @doronbehar (10998835)
Logs: https://github.com/doronbehar/nixpkgs-review-gha/actions/runs/51064188386/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/46mq7w0sppvpyxlnvc9vvhkwy4ygpvs7-kicad-mcp-server-2.10.0 \
  /nix/store/gbih06ppv585brnvp9pr2pynha0waddr-python3.14-atopile-0.15.9 \
  /nix/store/6mgcax2xpmj1cw4xb6yxx52ham7zm3ck-python3.14-kicad-skip-0.2.5 \
  /nix/store/wyxc1jfclna6nr69i10n5yd9n4p6v4y0-python3.13-atopile-kicad-python-0.5.1 \
  /nix/store/hzrvbriv2xvn7xshp5x89ddf9fh8p7rz-python3.14-atopile-0.15.9 \
  /nix/store/wc0d7zald9lax2nr7a2iqa8c29i5bgay-python3.14-atopile-0.15.9-dist \
  /nix/store/admgsmbpb0xgjsx8qzx82z1yrcmbd1ns-python3.13-pynng-0.9.0-dist \
  /nix/store/j59gip39mwsdsyfpyqpfs6y7l89hvf74-python3.13-kicad-python-0.9.3-dist \
  /nix/store/3bb453rcwgm56mz09vvgbfiml6njisg7-python3.14-kicad-python-0.9.3 \
  /nix/store/symr0220vimz7yjnwhhb1zfrgqm2ch7x-python3.14-atopile-0.15.9-dist \
  /nix/store/dz2198m3js6c6aq7ids6vf799dmwypcf-python3.13-pynng-0.9.0 \
  /nix/store/lrir5f5qamakh6knnx6rd5yd5jk9w8a6-python3.14-atopile-kicad-python-0.5.1 \
  /nix/store/5sspf2dj5gfwhalrzh6d6rvi2q6z487r-python3.14-kicad-python-0.9.3-dist \
  /nix/store/0rr5x0arhfpiyl6i7h3axvp2kixnignr-python3.14-atopile-kicad-python-0.5.1-dist \
  /nix/store/fzdnyi60dlmfx74lvvbzp4ad9yc5zm92-python3.13-atopile-kicad-python-0.5.1-dist \
  /nix/store/7qx1mdym9rr7f9zxm7z2zmzxc8dsdmw8-python3.14-pynng-0.9.0 \
  /nix/store/mr6scz9f99jlph0nl6s5jzgdpn1fi6in-python3.13-kicad-python-0.9.3 \
  /nix/store/y85426h2ciz6v5mv7njg2wr41309yjc1-python3.14-pynng-0.9.0-dist \
  /nix/store/fj14xwlqi0i04gz53xzy013jk69s09bv-python3.14-kicad-skip-0.2.5-dist \
  /nix/store/6jrvvzp74pspiifpmz3wfjka3dw58z5g-python3.13-kicad-skip-0.2.5 \
  /nix/store/rkv7xdpbppnjdq47w3i38pn6frry6ari-python3.13-kicad-skip-0.2.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/qbp69cqw5fy607m4mpc159izi8k1kl9c-python3.14-kicad-skip-0.2.5 \
  /nix/store/1xschp6hfq908179zgggn05rk64civfz-python3.13-kicad-skip-0.2.5-dist \
  /nix/store/a9iv2kk1gv8hgj6ac1i4gz02x50bwh9k-python3.13-kicad-python-0.9.3-dist \
  /nix/store/3l4jsdnjfww95wfhjrgcv1w18ap1pcxh-python3.14-atopile-0.15.9 \
  /nix/store/2bnqf50nvs9ikdv37rvjaqqikpkgn5gc-python3.14-atopile-0.15.9 \
  /nix/store/1zy4b9azawzja9y9za78yvs7h5mby7mv-python3.14-atopile-kicad-python-0.5.1 \
  /nix/store/an2614hvpllk13hvnsaj2l8fh7cfs05a-python3.14-pynng-0.9.0 \
  /nix/store/rvwy0c2wr0cv95a1n4hvicc5d3kcba5b-python3.14-atopile-kicad-python-0.5.1-dist \
  /nix/store/1xagdb9j3zkb548k50542cdhhw9k6icp-python3.14-kicad-python-0.9.3-dist \
  /nix/store/s7j440nplf2p4x7q7n0r91v7mbyip197-python3.13-pynng-0.9.0-dist \
  /nix/store/jf4czmzv303pw3p1rgzmxdm200bhaja1-python3.13-kicad-python-0.9.3 \
  /nix/store/5s4x36zjl2wdz6bffs0530camypc1cz0-python3.14-atopile-0.15.9-dist \
  /nix/store/flq8l69nhzcwkz005lvjha0cq44zmhr1-python3.14-pynng-0.9.0-dist \
  /nix/store/k2l56hz0h21lg7nlpnqqdg2f313xsaiy-python3.13-pynng-0.9.0 \
  /nix/store/dgpffl8i85wbwm6xdizwjxjv0kya1008-python3.13-kicad-skip-0.2.5 \
  /nix/store/b3an8hy90vsr7i6zas4xwicjjm5ji7zf-python3.14-atopile-0.15.9-dist \
  /nix/store/8k5334y74dckkjxksxcsmnsamib3sh8x-kicad-mcp-server-2.10.0 \
  /nix/store/1i1nwgpnzxz0k8dcwfl08h74pv24cgyw-python3.13-atopile-kicad-python-0.5.1-dist \
  /nix/store/f0jc39qq4bn6i1jvif80qwrj0avyb993-python3.14-kicad-python-0.9.3 \
  /nix/store/dqba461r02rwsrvmnh629z39pibdy4pb-python3.14-kicad-skip-0.2.5-dist \
  /nix/store/hhhvggfkxqnjzwwdj0m86hm3gm04g80l-python3.13-atopile-kicad-python-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://doronbehar-general.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    doronbehar-general.cachix.org-1:Z02FrdKyRXp0Hp/hHkHCW1A4dvC8O3cIMvuLTCCsHtg=
  ' \
  /nix/store/3bjlnqn7a6a40gr5hl0c21vzzfsc85qd-python3.13-kicad-skip-0.2.5-dist \
  /nix/store/wv3h56b9gpnxfgj9q355g03q6wvik8m3-python3.14-kicad-skip-0.2.5 \
  /nix/store/vwkrsm2lvbpqbzizv96nhv4m1j4km249-python3.13-kicad-skip-0.2.5 \
  /nix/store/8n8rrwq691kpf95d6bg90nn7b6mxaj0f-python3.14-kicad-skip-0.2.5-dist
```
---
### `x86_64-linux`
:white_check_mark: 11 packages built:

- python313Packages.atopile-kicad-python
- python313Packages.kicad-python
- python313Packages.kicad-skip
- python313Packages.pynng
- kicad-mcp-server
- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.kicad-skip
- python314Packages.pynng
- python314Packages.atopile
- atopile

---
### `aarch64-linux`
:white_check_mark: 11 packages built:

- python313Packages.atopile-kicad-python
- python313Packages.kicad-python
- python313Packages.kicad-skip
- python313Packages.pynng
- kicad-mcp-server
- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.kicad-skip
- python314Packages.pynng
- python314Packages.atopile
- atopile

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- python313Packages.atopile-kicad-python
- python313Packages.kicad-python
- python313Packages.pynng
- python314Packages.atopile-kicad-python
- python314Packages.kicad-python
- python314Packages.pynng
:white_check_mark: 2 packages built:

- python313Packages.kicad-skip
- python314Packages.kicad-skip
