From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soco: 0.32.5 -> 0.33.0
Date: Thu, 26 Nov 2026 03:46:24 +0000
Message-ID: <592862.c7182010689@nixpkgs.nixlore.dev>
In-Reply-To: <592862@nixpkgs.nixlore.dev>
References: <592862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592862#issuecomment-7182010689
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126034624.U-QAhSzVFfVp6_8aiSgn71BFKjYIXGSEWYzifSA9FKM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592862`
Commit: [`10b330be75e58ec1d345ead1b44379f7b8a0fdf3`](https://github.com/NixOS/nixpkgs/commit/10b330be75e58ec1d345ead1b44379f7b8a0fdf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10b330be75e58ec1d345ead1b44379f7b8a0fdf3..pull/592862/head))
Merge: [`2cbacd1b3fbf276ad89d7b9b7faeabf783334777`](https://github.com/NixOS/nixpkgs/commit/2cbacd1b3fbf276ad89d7b9b7faeabf783334777)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45749508210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p145badlhfgggn848wyzh8vmqaqdxvqr-supergee-0-unstable-2023-11-21 \
  /nix/store/bfy1vyqh5ikv1xxwnhr2p5cfz77kcw18-python3.13-beets-2.14.1-dist \
  /nix/store/h76a7z32ld12yi9gxss86jnrfg74x7qn-python3.14-beetcamp-0.24.3-dist \
  /nix/store/7wc5pm9ii0byzf0y9hb6mad7cpdw3cgd-python3.13-beets-2.14.1 \
  /nix/store/psnjqrqiniaikmf583dr3zy6qb8b1qaz-quodlibet-full-4.7.1 \
  /nix/store/07h2jrmk8dzlf7fsg4fknnbpc242l55d-python3.13-soco-0.32.4 \
  /nix/store/0rzmr0r9pik6zk7b4ql4r43k0808wdib-quodlibet-full-4.7.1-dist \
  /nix/store/g4cf4xj5qg68xjg1v2z7p8a7idghvx2y-python3.14-beets-2.14.1-dist \
  /nix/store/641nxn39v729rcxrg8n5dll15w6x6sqr-soco-cli-0.4.90 \
  /nix/store/pjan43z2m3jh92cl38bjvylycnvfm2fh-python3.14-beets-2.14.1 \
  /nix/store/pbxlwqh58v6d4davmnrrqmrc0gwfnbm4-homeassistant-test-sonos-2026.11.3 \
  /nix/store/qz3ca5vzj0p0jjgfyg9s8glch25rvk7v-quodlibet-full-4.7.1-doc \
  /nix/store/3cahy1jmicy3q302wr6p794y7rknb3qc-python3.13-beetcamp-0.24.3 \
  /nix/store/y5nzqd4ni61i764nprcjzr2356n3mwdz-python3.14-beets-2.14.1-dist \
  /nix/store/q4safx119gj36aqwr04vr67wpyr67q5k-python3.13-soco-0.32.4-dist \
  /nix/store/cz449kg6p3h11y4pni86fdm03f2hhhmk-quodlibet-xine-full-4.7.1-dist \
  /nix/store/1dh3avv7dcbv7afgwn2gmpam04234zy7-python3.14-soco-0.32.4-dist \
  /nix/store/8jxjnb1b9dvkw82lzb7fx9m3f3ry93xq-mkchromecast-unstable-2025-12-21 \
  /nix/store/7rnibc8ilr5k72j3j9farn8zynp6pgnp-python3.14-beets-2.14.1 \
  /nix/store/kw8hklv3qyhav0q1gqmfn57i5rr0yzgh-redlist-0-unstable-2026-01-30-dist \
  /nix/store/zx3jlgb4lng5a502ncgx1frwxqk5cd3i-quodlibet-xine-full-4.7.1 \
  /nix/store/nrpda8zqwanqjazv3wqanxnnlgfd9y5s-redlist-0-unstable-2026-01-30 \
  /nix/store/bqczf3pw18ms42n7bccb31v9asxj943j-python3.14-soco-0.32.4 \
  /nix/store/g3ihymb8x2i1dg8zc8ws4k3hl0b36ha8-python3.14-beetcamp-0.24.3 \
  /nix/store/6vnpldp1wh3bg9qpzjj9vaqnn2ray0ks-python3.13-beetcamp-0.24.3-dist \
  /nix/store/bnx1r0141md7x7aagjzjki0cv3gjif9w-soco-cli-0.4.90-dist \
  /nix/store/srys92g0zsrc097l9w71ss6iwyzqn2sp-quodlibet-xine-full-4.7.1-doc \
  /nix/store/bqrxc2zfbidn70ya7z918wq9ln5xlngp-mkchromecast-unstable-2025-12-21-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rl0kxs1bcpxd9ykip7xhs7i2xgi1k1di-python3.14-beets-2.14.1 \
  /nix/store/480i9sdbxa86788j9z6xqn23ih9nvnxf-soco-cli-0.4.90 \
  /nix/store/9ryb3dw7m3bsrq2cgxp6ikw1kbzyvjw9-quodlibet-xine-full-4.7.1 \
  /nix/store/6i8dz06hvasbrzig4mbaq38xfwqbpa70-quodlibet-full-4.7.1-dist \
  /nix/store/j94blqmqvm79k845qzh6207wccmpch1f-soco-cli-0.4.90-dist \
  /nix/store/yc9dx8gvq0x3rhvx288bpyvrrlr35kn5-python3.13-beets-2.14.1 \
  /nix/store/xbak6jq3kr1nbfllmp5j80mvkg5hrafd-quodlibet-xine-full-4.7.1-doc \
  /nix/store/xvhrprxwxryh5v2fdlynl3g84nxnsh35-quodlibet-full-4.7.1-doc \
  /nix/store/yylj6k97r0gsciywvm18qd51pkyv8f88-python3.13-soco-0.32.4 \
  /nix/store/phk2dlhjvd628bzakhgd2slf46x6kn3s-python3.14-beets-2.14.1-dist \
  /nix/store/c5gf8lhfacys19r8z8h51j3sqicivw4n-mkchromecast-unstable-2025-12-21 \
  /nix/store/hjgzakw5dsfi66lkcg7n4l32pcvh3mcp-python3.14-beets-2.14.1-dist \
  /nix/store/iv4vvc0d48hqvl9qac9gx03ailxr4ymj-python3.13-soco-0.32.4-dist \
  /nix/store/3pmhjgj85ma6h6hl7hmc7p820pxzgbi1-homeassistant-test-sonos-2026.11.3 \
  /nix/store/0d75zk5y02f1iagf14qk1903qjpflsgk-python3.14-soco-0.32.4-dist \
  /nix/store/r6xc23laj142b5g5zmbjbrirjy1jm720-python3.14-beets-2.14.1 \
  /nix/store/x00rbsf5mab3d8rk0kd7yr03bdvnvwbz-mkchromecast-unstable-2025-12-21-dist \
  /nix/store/xnzb3dk8ak5gw2bl2cljk4k518yd1bix-python3.13-beetcamp-0.24.3 \
  /nix/store/pb015wh19b6c9k7bl4fvkq8m6bi3rr64-redlist-0-unstable-2026-01-30-dist \
  /nix/store/znn9h7hy30pigymk9d2chra7gxadif4b-python3.14-beetcamp-0.24.3 \
  /nix/store/7wk85ny51mziwp8cs5s1lk1yaq4qlihg-python3.14-soco-0.32.4 \
  /nix/store/m0zcxi3w6d7izkrs0z4l5zksrvzi6n3v-python3.14-beetcamp-0.24.3-dist \
  /nix/store/75sljghhmwdbivwvai0llkcbj6996aki-python3.13-beetcamp-0.24.3-dist \
  /nix/store/hjmc7g5rgi1jdxfafi26abgh787vwzqz-python3.13-beets-2.14.1-dist \
  /nix/store/vf9z3cxz6nj1l1kzkwwk4z04wilj1sc3-supergee-0-unstable-2023-11-21 \
  /nix/store/scvh33xis9w8jmk1ca90i8nvknagc7v2-quodlibet-xine-full-4.7.1-dist \
  /nix/store/v40jlwnwwisqsgyplkxi3qxy1cqfj0fb-redlist-0-unstable-2026-01-30 \
  /nix/store/a24r2xq78k2sdqiq553gs9ny93a0mb0i-quodlibet-full-4.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xzrv6hr48bcwcc9jq0nk06a38cqcy36d-python3.13-soco-0.32.4 \
  /nix/store/ryfrky9p59b0vfr733iybk68i2h68a70-python3.14-soco-0.32.4-dist \
  /nix/store/3z2asj4pdp0aggggw7lnzxw9sjgsgz6v-python3.13-soco-0.32.4-dist \
  /nix/store/sda7yybrlc1kd3k9hqsgcq9wlfgcz06c-python3.14-soco-0.32.4
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 14 packages built:

- mkchromecast
- beets
- python313Packages.beets
- python313Packages.soco
- python313Packages.beetcamp
- python314Packages.beetcamp
- python314Packages.soco
- quodlibet-full
- quodlibet-xine-full
- redlist
- soco-cli
- python314Packages.beets
- supergee
- tests.home-assistant-components.sonos

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 14 packages built:

- beets
- mkchromecast
- python313Packages.beetcamp
- python313Packages.soco
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.soco
- python313Packages.beets
- quodlibet-full
- quodlibet-xine-full
- redlist
- soco-cli
- supergee
- tests.home-assistant-components.sonos

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- beets
- mkchromecast
- python313Packages.beetcamp
- python313Packages.beets
- python314Packages.beetcamp
- python314Packages.beets
- redlist
- soco-cli

  :white_check_mark: 2 packages built:

- python313Packages.soco
- python314Packages.soco
