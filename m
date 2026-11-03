From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csvw: 3.7.0 -> 5.0.0
Date: Tue, 03 Nov 2026 18:02:14 +0000
Message-ID: <518041.c6611623622@nixpkgs.nixlore.dev>
In-Reply-To: <518041@nixpkgs.nixlore.dev>
References: <518041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518041#issuecomment-6611623622
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103180214.mP2vOVVTvavjheMtQ_qzE7tSB3Ga7loLrpzBSlRlx0A@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 518041`
Commit: [`f7eaa645a874685f55872ebb701f6697609cc302`](https://github.com/NixOS/nixpkgs/commit/f7eaa645a874685f55872ebb701f6697609cc302) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7eaa645a874685f55872ebb701f6697609cc302..pull/518041/head))
Merge: [`85383dde8a1d5ce5b48b75da93090c2a8adee24b`](https://github.com/NixOS/nixpkgs/commit/85383dde8a1d5ce5b48b75da93090c2a8adee24b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41658610165/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkygy4f8q8lxlk8ji67fqv8nxbdvnl66-python3.14-phonemizer-3.4.0-dist \
  /nix/store/8bf83kvjpiy71cyisd7c6359jaw4yfv9-python3.13-llm-sentence-transformers-0.3.2-dist \
  /nix/store/4rib2nykk02w4j4s1vnjfn84q4bzgqvz-python3.14-csvw-4.1.1-dist \
  /nix/store/4pn6gsc3jlm60p5szdfi6rir3l9vbza1-python3.14-manifest-ml-0.1.9 \
  /nix/store/hppi0fx2vym8nnyblssj27kqxn6sq28l-python3.14-llama-index-embeddings-huggingface-0.8.0 \
  /nix/store/35kbhprm5g4hxpgv4xd0dkxj866rcqx4-python3.13-sentence-transformers-6.2.0-dist \
  /nix/store/yax33n5kzhg48z5pyc6kdm05qvxpn5an-python3.14-misaki-0-unstable-2025-06-16-dist \
  /nix/store/ih8i9ma084fyb2zy8kvqxl1rxmbfp2vn-paperless-ngx-3.3.4-dist \
  /nix/store/zlyp474cs48j27vn9ywbz9yd4nqlw5q8-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/c0wy69b71vfzlwf13h9nanzm1z0847j4-python3.14-llm-sentence-transformers-0.3.2-dist \
  /nix/store/zk7jqn538nw0fmdwpj19c6mn547hrljr-python3.13-manifest-ml-0.1.9 \
  /nix/store/c4nafkigvki3vwkr8vg8hgbvxv7g8fhb-python3.13-segments-2.4.0-dist \
  /nix/store/d60izqrj3mwrw261ndbsh56izf5pbwva-python3.14-daft-0.7.26-dist \
  /nix/store/p75dxil3830svg70yak1qp9xaysfm1b5-python3.14-daft-0.7.26 \
  /nix/store/f7npbk1anl6qqnl6v275bl53migriby3-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/dlp7k0qam28g3ga6j5f2l3mm7y5xnyia-python3.13-misaki-0-unstable-2025-06-16 \
  /nix/store/d1g0r0fzh5p4bvaivr9dpqpgxqnsa16z-python3.13-misaki-0-unstable-2025-06-16-dist \
  /nix/store/gzw5jipkkrzan687la6ifs03vzvbd1fd-python3.14-llama-index-embeddings-huggingface-0.8.0-dist \
  /nix/store/6la3i4ayx3pfqykbg8s8srma40q6djyd-python3.13-csvw-4.1.1 \
  /nix/store/prxl1d78b4s0pfwl9vxda9d11kqkwmsb-python3.13-llama-index-embeddings-huggingface-0.8.0-dist \
  /nix/store/7gs11kz895d0rwdzfzvjd07a02af0q1i-python3.14-phonemizer-3.4.0 \
  /nix/store/y3bv6fkvs4lkh5y9bk4fvkakcn4ymr24-python3.13-csvw-4.1.1-dist \
  /nix/store/4c7jv3yw081czz8hmx899hqqd1rap02z-python3.14-llm-sentence-transformers-0.3.2 \
  /nix/store/4ysj7zddi8rrwam14nb756rra7mqs6bv-python3.14-sentence-transformers-6.2.0 \
  /nix/store/89h67pj5wh1b167f5w8qzsi63hdjx5wc-python3.13-daft-0.7.26-dist \
  /nix/store/2180d7n5ic3hg6gzci8vg6p1vkq2d8xa-python3.14-langchain-huggingface-1.2.3 \
  /nix/store/mqr7mcx0fn4kwgcpfflw0jlybxd4v4nl-python3.14-segments-2.4.0 \
  /nix/store/pqz258bcs3vcy7myi7zabcy29j82awc7-alpaca-9.2.5 \
  /nix/store/49840pbz9zph4kp094cj7d281wcb7ak2-python3.13-phonemizer-3.4.0 \
  /nix/store/4sv7cdf3pb5473xkdf84lc4hg6sw1s62-python3.13-segments-2.4.0 \
  /nix/store/lipp8rj4ibgrhygw704hmra3ym0yqwad-python3.13-llama-index-embeddings-huggingface-0.8.0 \
  /nix/store/2pvysaaw1wb6sis1v7svnqknhprmcbq1-python3.13-sentence-transformers-6.2.0 \
  /nix/store/bzfkrl06h04g2s00jnx8hmykc5calcgh-python3.14-phonemizer-3.4.0-dist \
  /nix/store/iyxw45if9pzh8la3lnmmx2gayc18h094-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/1pb5gh561911rrja5xlr2l903v94cdg7-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/6wp8gq2ck5frwcqqg796md7pzh64wi1m-python3.14-misaki-0-unstable-2025-06-16 \
  /nix/store/9jn5n48dc68fcs2pj1k44hficylbbsl8-python3.13-manifest-ml-0.1.9-dist \
  /nix/store/zmblax668yr2sg4bsrankyw2jlv0rjkz-python3.14-segments-2.4.0-dist \
  /nix/store/1dyx3pjzdrbbxzisfr7q6bik64rzgmhy-python3.13-daft-0.7.26 \
  /nix/store/92x8nsx60w3kw9wv15i8bzcwda8d98jv-python3.14-csvw-4.1.1 \
  /nix/store/f4zjkqij7qi9j3wbx36ms4qb4d7vr5gh-python3.14-manifest-ml-0.1.9-dist \
  /nix/store/xp0nfd7sv87hb0qbf0ma3znyjxkqla4f-paperless-ngx-3.3.4 \
  /nix/store/dmfr9v58n04xf7bayfisdfbcagl643ij-python3.13-phonemizer-3.4.0-dist \
  /nix/store/03xiavjrw3wdpmsgl1xxgf5gf3q7znjc-python3.14-langchain-huggingface-1.2.3-dist \
  /nix/store/2n2cv8khq533p7kkq8as7vsfhbfl3vc1-python3.13-langchain-huggingface-1.2.3-dist \
  /nix/store/c227hvppbn3bp1w4kq4n4k1w7zwws0nv-python3.13-llm-sentence-transformers-0.3.2 \
  /nix/store/yy2fbf90h2nl5p4ws6nspz14dbwvdny4-python3.13-langchain-huggingface-1.2.3 \
  /nix/store/jdrgjc6yjwqr67q60x6hrbng4j0vx89h-python3.14-phonemizer-3.4.0 \
  /nix/store/mlkil7jsaqlx32x6s95b98maii8pqrfn-python3.14-sentence-transformers-6.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g68635z1ywqa9pcbbz2lpq2qwya2i9w3-python3.14-phonemizer-3.4.0 \
  /nix/store/9b9n95crmca0hxmsclflk1qsrc5q9a60-python3.14-csvw-4.1.1-dist \
  /nix/store/05hc4jxpvwhcm4l9mi2f6yfv10clyq6b-python3.14-llama-index-embeddings-huggingface-0.8.0-dist \
  /nix/store/lllbpd1s99lrc08d1g7wscx2b5khqvbg-python3.14-sentence-transformers-6.2.0 \
  /nix/store/riwcaykagspbncm860lgaigasy60dxga-python3.14-langchain-huggingface-1.2.3 \
  /nix/store/adkn9la5cyj4h2pbybh4a4v14wv95i71-python3.14-langchain-huggingface-1.2.3-dist \
  /nix/store/xc2na8f2a4pp5mfpfzjsphkvkcfscv8f-paperless-ngx-3.3.4-dist \
  /nix/store/rxlyarpss2w7gcaspz8xlx46jbfa5h5h-python3.14-llm-sentence-transformers-0.3.2-dist \
  /nix/store/py0wix71m4dzzhwbl7vqc0lzb4mn0c8w-python3.13-phonemizer-3.4.0-dist \
  /nix/store/kxrvpx6a62dg500v3wvyk3pzp5g68zbf-python3.14-csvw-4.1.1 \
  /nix/store/61y40iz8mx4d6pw5wcbvczh4wwxb3w1c-python3.13-kokoro-0-unstable-2025-06-16 \
  /nix/store/n3q8db28a0q5a33h0vgxcl0x76k2xxk7-python3.14-phonemizer-3.4.0 \
  /nix/store/9sds5zdm5zbmk22z59hx1npz01ypnd5k-python3.14-misaki-0-unstable-2025-06-16 \
  /nix/store/cs0lj03hrpfr0x7n3yvswvcj26baqy2a-python3.14-daft-0.7.26 \
  /nix/store/mxavkhax5ipjzm3ljyhvvpmymzbyd1jm-python3.14-kokoro-0-unstable-2025-06-16 \
  /nix/store/6zjyxp9klb22nc0s57slivlm7w9a1csz-python3.14-phonemizer-3.4.0-dist \
  /nix/store/q32l1k7818l72xdjk83mflyc25fvc83y-paperless-ngx-3.3.4 \
  /nix/store/8k68rlba1c19i8w8fqpk1nfkfcyf14yd-python3.13-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/3r4gs32i6qyc2r6lwpsfza213zi2z9sb-python3.14-llm-sentence-transformers-0.3.2 \
  /nix/store/dhw8hyy3z7qw833jpbi5pdfzvyd8v9mg-python3.13-csvw-4.1.1-dist \
  /nix/store/0qz94myhl0xrhbzch31fklqap3ib3g3j-python3.14-manifest-ml-0.1.9 \
  /nix/store/gwhk80drraw61y4x6mzj76pxdnkhx2y9-python3.13-misaki-0-unstable-2025-06-16 \
  /nix/store/spdvirk2zxmnnfvl3jp3pikz24qv6bmx-python3.13-segments-2.4.0-dist \
  /nix/store/754wvlxv4q3m9sazxj14nw80rnissrak-python3.14-phonemizer-3.4.0-dist \
  /nix/store/z8k1vm7bqqqb9cyba4w11dhs8k9f630a-python3.14-kokoro-0-unstable-2025-06-16-dist \
  /nix/store/as17n0md36lrar0i1p12rwh0xl346x4f-alpaca-9.2.5 \
  /nix/store/nfz6rm6aznrl15dcffp0l5r7vgkhip12-python3.14-manifest-ml-0.1.9-dist \
  /nix/store/7ags46rkbbgdy3k5ngs40a1swb5r5n0h-python3.13-misaki-0-unstable-2025-06-16-dist \
  /nix/store/9mrkbg5ssi0hszj7yr7gqisa2apx8g70-python3.13-csvw-4.1.1 \
  /nix/store/kf73h5c2h7c8d4j9xrxvzamrsirr5mpl-python3.13-segments-2.4.0 \
  /nix/store/f3add6a4rlw4zn2vpbzj0kdsidivhqf4-python3.14-segments-2.4.0-dist \
  /nix/store/rmjlgsyk76c36q6avpmc3avhxrfsgv94-python3.13-phonemizer-3.4.0 \
  /nix/store/kc2fw3gsxnjpvh32p9sfszkk8ymmcapz-python3.14-misaki-0-unstable-2025-06-16-dist \
  /nix/store/0q56xrv7sfqwgpgd45jzr1ldnk4m1k46-python3.14-segments-2.4.0 \
  /nix/store/8nq6h1iv2dq189vk8zgkxga9sd06yi3l-python3.14-llama-index-embeddings-huggingface-0.8.0 \
  /nix/store/k56ih6x6x15h6xp8li5gwyca1mvl64nf-python3.14-sentence-transformers-6.2.0-dist \
  /nix/store/2r1hx59yg200hcm46pvg7mp3m9y6a3l8-python3.14-daft-0.7.26-dist
```
---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- phonemizer
- python313Packages.csvw
- alpaca
- paperless-ngx
- python313Packages.daft
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python314Packages.csvw
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.misaki
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.daft
- python314Packages.manifest-ml

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.daft
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.sentence-transformers
- python313Packages.langchain-huggingface

  :white_check_mark: 19 packages built:

- phonemizer
- python313Packages.csvw
- alpaca
- python313Packages.kokoro
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.segments
- python314Packages.csvw
- paperless-ngx
- python314Packages.daft
- python314Packages.kokoro
- python314Packages.llm-sentence-transformers
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.manifest-ml
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.misaki
- python314Packages.langchain-huggingface

---
### `aarch64-darwin` (sandbox = true)

  :x: 24 packages failed to build:

- paperless-ngx
- phonemizer
- python313Packages.csvw
- python313Packages.daft
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python314Packages.csvw
- python314Packages.daft
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
