From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-protos: 1.0.455 -> 1.0.656
Date: Sat, 07 Nov 2026 12:43:56 +0000
Message-ID: <509417.c6707097836@nixpkgs.nixlore.dev>
In-Reply-To: <509417@nixpkgs.nixlore.dev>
References: <509417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509417#issuecomment-6707097836
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107124356.TD6JN65bebti2y2FS7pucLD4KcFUsrwIitOYxlMG4KU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 509417`
Commit: [`1f39e6cba6426156b0718c00a965663ae2c66600`](https://github.com/NixOS/nixpkgs/commit/1f39e6cba6426156b0718c00a965663ae2c66600) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f39e6cba6426156b0718c00a965663ae2c66600..pull/509417/head))
Merge: [`bbbbfc9b757764f0b331ce58138e3a21a6f5eb33`](https://github.com/NixOS/nixpkgs/commit/bbbbfc9b757764f0b331ce58138e3a21a6f5eb33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42371358470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1igxnsgjn3ilpn2ga76vxp8pnbkqsqfv-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/9swxnp38rm3bg5pd3fmn1iyvi3hz6574-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/4drmf4fb4dx4wj06xmqiqs06w3dgjnp2-python3.13-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/qpa04fq4xs6vhk3r8r1hw39k3jkafdj8-python3.14-dbt-core-1.11.2-dist \
  /nix/store/rsvdl29l619m602ir8ynav0hl33h17cg-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/jfdphib101s61blwjq027182yi0dfamh-python3.13-dbt-protos-1.0.623 \
  /nix/store/f4l98ajsqv0bmymyca3f2536046g36l5-python3.13-dbt-core-1.11.2-dist \
  /nix/store/08i34x6g91mc88a6nddrc737z5mrwhs7-python3.14-dbt-protos-1.0.623-dist \
  /nix/store/r4jg30k73647yvabmzzinkrlfr50bq00-python3.14-dbt-bigquery-1.9.1 \
  /nix/store/mg7mz6yis68pzfj5r45pim1bv6v2jqzl-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/9mjcqhbfv8569b2liirp28hd5vyihjxf-python3.14-dbt-core-1.11.2-dist \
  /nix/store/7mix98r49i9xl7grsd825wsxmwslyqlp-python3.14-dbt-core-1.11.2 \
  /nix/store/fwlqcdk5602q62rxg87j68b96v3ipcfd-python3.14-dbt-bigquery-1.9.1-dist \
  /nix/store/9wyb26bq7rr4sh2id5ikw7wa2bgbbakk-python3.13-dbt-adapters-1.24.5 \
  /nix/store/l2ssdxqpibv52gskajjd2wb88wqxrp2k-python3.14-dbt-postgres-1.9.0-dist \
  /nix/store/0vnk3p2pb08n1gjlfz40qqbvvcgzhz5a-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/pq54mpixh49aymyfqh6s4fq56hqkiqsz-python3.13-dbt-postgres-1.9.0 \
  /nix/store/3s2idls3z20hjpph7jsm5zhx49i81vfc-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/6rn4yl3yh5aqddfvp7h8njgmsfjgy6rr-python3.14-dbt-adapters-1.24.5 \
  /nix/store/fkc6ms58va13r02d47kr1qjcxkbsrf3r-python3.13-dbt-core-1.11.2 \
  /nix/store/z2zj7p8w1s432lv8glz2w672x8x89xdp-python3.14-dbt-postgres-1.9.0 \
  /nix/store/jqy05gkwyvrkl1v9g90v8b8q5yms4i1p-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/4w97qpxqfh5rpl108nwxg8siirsjdv5d-python3.14-dbt-core-1.11.2 \
  /nix/store/wv0a13cpw31l7ywh7yxpxrrhqgrdfbd1-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/153lbh1zlgncgigici7crz1wh7g769jh-python3.13-dbt-protos-1.0.623-dist \
  /nix/store/v82kw8d93wq37c6xi1yp0agf0z9b9r8i-python3.14-dbt-protos-1.0.623
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqakffjasxbb7s3zins6l9dynspcf6sw-python3.14-dbt-protos-1.0.623 \
  /nix/store/7isv269d2kj2041glmkzpznyxwn9fgsv-python3.14-dbt-core-1.11.2 \
  /nix/store/b22plp4dhjvfpmilg43skr0z6k23af9x-python3.14-dbt-core-1.11.2 \
  /nix/store/icg10mvjb1g59l9lzrvz75d6p306b3k8-python3.14-dbt-core-1.11.2-dist \
  /nix/store/xc074pga3aahpflhbgfra01yhqac5gzg-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/9cxgqldv5gfm68vf98r1caakxmb8nr2d-python3.14-dbt-core-1.11.2-dist \
  /nix/store/zzi79vrh28zim3jjrqb34vqlrhnwhvby-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/mwg2inana5w74fwzpdfq1fvmq9a2smih-python3.14-dbt-protos-1.0.623-dist \
  /nix/store/105qhk2ybari6inj1x7xs2wjgmvzbyx8-python3.13-dbt-protos-1.0.623-dist \
  /nix/store/vvvvimviq8qdyk8ayb26f8vaklfd6656-python3.14-dbt-bigquery-1.9.1-dist \
  /nix/store/nhvnk40bdja52bpnszj3bh19x1l8n2zc-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/c46sa80xvyr75mn3h03qn1q4vrkir68m-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/wa31ffnfwrl5hq0d6bfq80x9frh6w492-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/ff2pxwcmam0pbm5qandilzi5826vyvfp-python3.13-dbt-adapters-1.24.5 \
  /nix/store/flvzj7li46r6ivb0h6bz1cf1mad7j5h4-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/sgl4nlrdyzpdwscmxah9wh5klm0k9pa3-python3.13-dbt-core-1.11.2 \
  /nix/store/d0izhxndsdq67k429j4l20470176gq8p-python3.13-dbt-postgres-1.9.0 \
  /nix/store/0gr8wlypalryxy0agyqvyrdla7a1hhkw-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/p0drn5ikzz6pjf1bpag619y955zw0aca-python3.13-dbt-core-1.11.2-dist \
  /nix/store/nx1ns1j99q87zzj0r65p25xrlcp9n9v0-python3.13-dbt-protos-1.0.623 \
  /nix/store/fqp6kawfvrhxz59gmlsl1ln5m3wgr336-python3.14-dbt-postgres-1.9.0 \
  /nix/store/2p13s9wxavpimsz7gr7awr9yrwyj4a5s-python3.14-dbt-bigquery-1.9.1 \
  /nix/store/xl47m15r5ncpimbvz9rk1igxr1ar1bqq-python3.14-dbt-adapters-1.24.5 \
  /nix/store/gkxqy25h1na4glxj4gj03x9724g0kmwh-python3.14-dbt-postgres-1.9.0-dist \
  /nix/store/zra9rm35ijz5r9mfdl3ai2517g2b3jf3-python3.13-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/vl04qx9ky7sf6jx7psypbz2d9f7ifw97-python3.13-dbt-postgres-1.9.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxnk1rhqhd64v4az8fjdrk3vwfkyf56y-python3.14-dbt-bigquery-1.9.1-dist \
  /nix/store/h6fp1z1sqbfp1yjh2mfhka9kgxd29kiv-python3.14-dbt-core-1.11.2 \
  /nix/store/0w3imgmqf6q1022iq29h01lr6x9y76w0-python3.14-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/kw4c3z1r3n2kp85axrabny75n4vhip88-python3.13-dbt-protos-1.0.623-dist \
  /nix/store/dlb5p9zy5pbggk4y8a9h3phhmmrnbf9i-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/5v2mark4wz40iawykm0bd9dgdaapmjcn-python3.14-dbt-postgres-1.9.0 \
  /nix/store/3f1c1f7nkixilmz9mp76xab98j6xiddi-python3.14-dbt-core-1.11.2-dist \
  /nix/store/iykzh8m4rm8h9b6061a2cmizlz3l73ci-python3.13-dbt-core-1.11.2 \
  /nix/store/kn2zsn8v5p4mhrrd0ymd3gdhv2f3k7pc-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/rsi3s647l5r16sa5d62ifynnd7hx7fbc-python3.14-dbt-adapters-1.24.5 \
  /nix/store/bd82f6q9lycfzrd5593qc4wlribjfdg4-python3.14-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/sbb6fpzp86q8lhjinnbfx5nwlc0b5pda-python3.13-dbt-protos-1.0.623 \
  /nix/store/fx9yi6da7nan63z9y0z1xj3cln2slg5c-python3.14-dbt-adapters-1.24.5-dist \
  /nix/store/wd6vvip9qv7anbjl7d3vj4fc9fd1j59h-python3.13-dbt-postgres-1.9.0 \
  /nix/store/k2qylnjzg01bvcdmjcpfnrpdmazzslqv-python3.14-dbt-postgres-1.9.0-dist \
  /nix/store/m13qwy3zdknsh4kk74fdsrsjciazgqqb-python3.13-dbt-adapters-1.24.5 \
  /nix/store/652qxr3sirzdnf5q5jpq18j4h02nf3g6-python3.13-dbt-common-1.39.0-unstable-2026-08-11 \
  /nix/store/jqgzx31b17sdchnjw0qrh70l61awqw0m-python3.14-dbt-protos-1.0.623 \
  /nix/store/2w72xj94dvkgd41nwx0z2gv6hldrrwfh-python3.14-dbt-core-1.11.2 \
  /nix/store/qihv5b8jqn73zgqfa9r7gn6yqlnbnwan-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/h9sb87i8aq207x6983z6q8gvan016rs5-python3.13-dbt-common-1.39.0-unstable-2026-08-11-dist \
  /nix/store/9kj0lqyvisqv9m57xcnh9lq6phjhgr9r-python3.13-dbt-adapters-1.24.5-dist \
  /nix/store/nrlphbfjgnz1r9cdxr8k2krqvmj1jr1j-python3.14-dbt-protos-1.0.623-dist \
  /nix/store/spmg9fanjyncj8wszsmf8iybdqk43d0s-python3.13-dbt-core-1.11.2-dist \
  /nix/store/3ka52b3b80liq6syb7ylpyyh2m912q68-python3.14-dbt-bigquery-1.9.1 \
  /nix/store/g9jq5v0jz8h34rpdgz16nqx99vf2j3xx-python3.14-dbt-core-1.11.2-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.dbt-redshift
- python314Packages.dbt-redshift
- python314Packages.dbt-snowflake
- python313Packages.dbt-snowflake

  :white_check_mark: 13 packages built:

- python313Packages.dbt-adapters
- python313Packages.dbt-common
- dbt
- python313Packages.dbt-core
- python313Packages.dbt-protos
- python313Packages.dbt-postgres
- python314Packages.dbt-adapters
- python313Packages.dbt-bigquery
- python314Packages.dbt-common
- python314Packages.dbt-core
- python314Packages.dbt-postgres
- python314Packages.dbt-protos
- python314Packages.dbt-bigquery

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake
- python314Packages.dbt-redshift
- python314Packages.dbt-snowflake

  :white_check_mark: 13 packages built:

- python313Packages.dbt-adapters
- python313Packages.dbt-common
- python313Packages.dbt-core
- dbt
- python313Packages.dbt-postgres
- python313Packages.dbt-protos
- python314Packages.dbt-adapters
- python314Packages.dbt-bigquery
- python314Packages.dbt-common
- python314Packages.dbt-core
- python314Packages.dbt-postgres
- python314Packages.dbt-protos
- python313Packages.dbt-bigquery

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake
- python314Packages.dbt-redshift
- python314Packages.dbt-snowflake

  :white_check_mark: 13 packages built:

- dbt
- python313Packages.dbt-adapters
- python313Packages.dbt-bigquery
- python313Packages.dbt-common
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-protos
- python314Packages.dbt-adapters
- python314Packages.dbt-bigquery
- python314Packages.dbt-common
- python314Packages.dbt-core
- python314Packages.dbt-postgres
- python314Packages.dbt-protos
