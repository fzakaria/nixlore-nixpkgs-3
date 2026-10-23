From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.5.18 -> 1.6.6
Date: Fri, 23 Oct 2026 10:36:31 +0000
Message-ID: <553483.c6362971380@nixpkgs.nixlore.dev>
In-Reply-To: <553483@nixpkgs.nixlore.dev>
References: <553483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553483#issuecomment-6362971380
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023103631.9kchVfE8G1wNTQ8F6BkWfQF-w7h8OKIgqZF-43TkDfA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553483`
Commit: [`3a283cedd0e2e0bd0ea7e3685b99965dd2819fe7`](https://github.com/NixOS/nixpkgs/commit/3a283cedd0e2e0bd0ea7e3685b99965dd2819fe7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a283cedd0e2e0bd0ea7e3685b99965dd2819fe7..pull/553483/head))
Merge: [`cabb7ed382c019a9ce0884b18c2877f56ec614a8`](https://github.com/NixOS/nixpkgs/commit/cabb7ed382c019a9ce0884b18c2877f56ec614a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39937955737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xnpd5wzx59ff5c85rbzqa3xdvw4s11j-odbc-0.3.0 \
  /nix/store/gfwv5vbr14vnyi1352pvbr8pxgk1grkj-tds_fdw-2.0.5 \
  /nix/store/lxsxxji6rks6qglajfzm3xrqm84f6bk8-php-pdo_dblib-8.3.36-dev \
  /nix/store/vksqf6jvj2442p8wbs81y1bgnrbxr3qn-heidisql-12.20 \
  /nix/store/dahc48c44q4m24hdkx8b7kp7j819rhb2-python3.13-pymssql-2.3.13-dist \
  /nix/store/w9sbxvzlmn8qn9vwa3jx7cf5b5ynq6nd-ruby3.4-tiny_tds-3.3.0 \
  /nix/store/9cq3hm3s2gcg3yzvjq0rx4rj4s76xfqg-odbc-0.3.0-doc \
  /nix/store/s9y8wfcklb2pz45yi0m7cjm1cvz4iswi-perl5.42.3-DBD-Sybase-1.23 \
  /nix/store/85x4xnzkm95xil1wd4b1b9mcxw7dzisw-freetds-1.5.19 \
  /nix/store/a09pcmzzbmbpr7dsjg3pfdd5fm5hjxa4-tds_fdw-2.0.5 \
  /nix/store/9sk7cia8crs59ixlb8qqpzln6bwsywj6-php-pdo_dblib-8.4.27-dev \
  /nix/store/7ph4xs3z3b5si6dxljl71r0zvhpbl3nc-php-pdo_dblib-8.5.12-dev \
  /nix/store/ifk62y97zyh7jxj9jfwv3l4x6bvxaky2-sqsh-2.5.16.1 \
  /nix/store/0m6j764pf4h7diajydifnfvr7ibi8dqx-python3.13-pymssql-2.3.13 \
  /nix/store/j53xynnh9zd6483a9xydh3ibfvn2nmnw-perl5.42.3-DBD-Sybase-1.23-devdoc \
  /nix/store/2dvcvp8npn0x7nb418ipbd9zwpv2yrps-php-pdo_dblib-8.3.36 \
  /nix/store/s7by23yp43ia548i5im3cr1264iacsak-python3.14-pymssql-2.3.13-dist \
  /nix/store/z16lmq9ck5j16yf93wrg9jckv77lx86b-php-pdo_dblib-8.4.27 \
  /nix/store/m0wiqg534j5p0k7diy97fhwmwk6c6md9-tds_fdw-2.0.5 \
  /nix/store/vih4x7jfhn6i7qzslld6zs6zx5isvhyn-ruby4.0-tiny_tds-3.3.0 \
  /nix/store/26dc7yibhpnb9i1z78s358glwim7mh5h-php-pdo_dblib-8.5.12 \
  /nix/store/n1qpz66fnwrvjzndjz4nnl1cpvdmj6db-python3.14-pymssql-2.3.13 \
  /nix/store/v928cvhcr9w0f5xh0xvggzwmk4hv90mm-check-mssql-health-2.7.7 \
  /nix/store/5sa4qbgk60sfqv2s8nb2smqj7r984b4f-tds_fdw-2.0.5 \
  /nix/store/665nprz8xdx0v9pm12hnl30ccm5b29d2-pgloader-3.6.9 \
  /nix/store/790j6q0xwb31r1m5bsp39ipxr6np0hgk-tds_fdw-2.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifh82wl0zk8xqp99qj0vbjab3zn8k1h5-tds_fdw-2.0.5 \
  /nix/store/ffs29wlhdlgzfy71larv4f355lp4gvxq-sqsh-2.5.16.1 \
  /nix/store/gl4lc0nrgvismf27kmvkv5pk8i6zsgrh-ruby3.4-tiny_tds-3.3.0 \
  /nix/store/jcj48br21v09rp04npy5ggfih547qxiw-tds_fdw-2.0.5 \
  /nix/store/p6n03w5iy36q6d0j6f9lwn7f071ghs3l-odbc-0.3.0 \
  /nix/store/dydmnghgkg3p17vawxxvszj08vf3i1w1-python3.14-pymssql-2.3.13 \
  /nix/store/qqnbz0z2fk7ylghn6dyv7ja6avl6ybfh-odbc-0.3.0-doc \
  /nix/store/03isqp3604xqgz28g9njafnp94mjbsr6-tds_fdw-2.0.5 \
  /nix/store/f18mylj9z5wmzmnc1f9vhck8pq8bn1cl-python3.13-pymssql-2.3.13-dist \
  /nix/store/9pa33nahazq7q0zhcg3z78l0s2fkjljp-perl5.42.3-DBD-Sybase-1.23 \
  /nix/store/a1b7n9rv1m5ixp28lqgc882yg16mdchl-php-pdo_dblib-8.4.27-dev \
  /nix/store/yicxlqwxpkvnzp9nc1hp2swcrhaqlqhg-freetds-1.5.19 \
  /nix/store/fmbw7d1l4mrm92b8dl97gdv5cghs5a4j-pgloader-3.6.9 \
  /nix/store/a6gkb6hpg0p31lwmcf52pbz4wgir2kna-php-pdo_dblib-8.4.27 \
  /nix/store/wm4kbnldypzjy18y586r6rs7wy807xnz-python3.14-pymssql-2.3.13-dist \
  /nix/store/mj7h2znf4a4jk7vxp0397fqczssag9mj-python3.13-pymssql-2.3.13 \
  /nix/store/2cz926c8zphshpfjc8s1fmrg6d1wbjml-tds_fdw-2.0.5 \
  /nix/store/d2r3zk4wwvywlk95xipyfhjl24dncf3m-php-pdo_dblib-8.5.12-dev \
  /nix/store/gklffnvvfbgmcqmj0b6rnfkjg63r9lck-php-pdo_dblib-8.3.36-dev \
  /nix/store/ndsmq9v0l5w72vx4a09zams3x5rgygjn-php-pdo_dblib-8.5.12 \
  /nix/store/8xaz7wscz20898bly62kibncmm2xl25c-perl5.42.3-DBD-Sybase-1.23-devdoc \
  /nix/store/2308zhn7k69sbzpv2hzfyhv8f47pjpkh-tds_fdw-2.0.5 \
  /nix/store/rrb0wn6nd9l9p5dh6vagfp3mrjv31bm1-check-mssql-health-2.7.7 \
  /nix/store/1k5zxjyxyq4rm37pw07gl5wrabiasirx-php-pdo_dblib-8.3.36 \
  /nix/store/fql386l3zfyj6xady1dqnfnxplcw7h0f-ruby4.0-tiny_tds-3.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xinfcbaxpgwwf7iddw5rnbwsbl5c3lb5-ruby4.0-tiny_tds-3.3.0 \
  /nix/store/qfy556wqk7y20r7ziqqzb15zvyd5hz74-python3.13-pymssql-2.3.13-dist \
  /nix/store/3dgaaphqnnmm6i8bwaa3s3bpzfx61ggz-freetds-1.5.19 \
  /nix/store/3259yg9bd4ca0gw3w1gkm1yh6p0kv358-tds_fdw-2.0.5 \
  /nix/store/xhzyibb7s17a6442i8c6x2ryw64dk7p0-python3.14-pymssql-2.3.13 \
  /nix/store/aapb15iwhpz4axraagnymy0v4kwvrbj8-pgloader-3.6.9 \
  /nix/store/zp22nr88cy6xfvnd9jkawddq36v9wcaz-odbc-0.3.0-doc \
  /nix/store/1id2s4pr2lligzyhh3i1bpigflmab1k1-sqsh-2.5.16.1 \
  /nix/store/hhm57hhv0zpz4wh34d1m1jqzbcw0h4m3-tds_fdw-2.0.5 \
  /nix/store/2np477a42xqgdnl4ifq3mdz5ir3ll1b8-perl5.42.3-DBD-Sybase-1.23 \
  /nix/store/xsxkpz2sq96im55jw0dk284x9bp8flkn-tds_fdw-2.0.5 \
  /nix/store/p7sg25mwd7b7kl8s3i67j4v873kjpi8g-python3.13-pymssql-2.3.13 \
  /nix/store/5z604pmpdlkqyy0v20g9q9p6dlabazrs-perl5.42.3-DBD-Sybase-1.23-devdoc \
  /nix/store/ba04zaiyp40wsjcbws2xfchv1r2484s5-tds_fdw-2.0.5 \
  /nix/store/idbw84kn1xjjczq7l0y2xix3b6qdgxfi-ruby3.4-tiny_tds-3.3.0 \
  /nix/store/pr7q5540ll1ydxj3fmlq8fjhm3gpnqqa-odbc-0.3.0 \
  /nix/store/6q7rw934b7wwhvjwmki96f555p7gw93q-python3.14-pymssql-2.3.13-dist \
  /nix/store/87zlrcwx6g81az3jzvikncnnjqw3rni0-tds_fdw-2.0.5 \
  /nix/store/y8lxgvayz7c0yrj3j1l9mngri9gdw1yr-check-mssql-health-2.7.7
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- php82Extensions.pdo_dblib
- rubyPackages_3_3.tiny_tds

  :x: 1 package failed to build:

- postgresql19Packages.tds_fdw

  :white_check_mark: 19 packages built:

- freetds
- nagiosPlugins.check_mssql_health
- perlPackages.DBDsybase (perl5Packages.DBDsybase)
- pgloader
- php83Extensions.pdo_dblib
- php84Extensions.pdo_dblib
- phpExtensions.pdo_dblib (php85Extensions.pdo_dblib)
- postgresql14Packages.tds_fdw
- postgresql15Packages.tds_fdw
- postgresql16Packages.tds_fdw
- postgresql17Packages.tds_fdw
- postgresqlPackages.tds_fdw (postgresql18Packages.tds_fdw)
- haskellPackages.odbc
- python314Packages.pymssql
- rubyPackages.tiny_tds (rubyPackages_3_4.tiny_tds)
- rubyPackages_4_0.tiny_tds
- sqsh
- python313Packages.pymssql
- heidisql

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- php82Extensions.pdo_dblib
- rubyPackages_3_3.tiny_tds

  :x: 1 package failed to build:

- postgresql19Packages.tds_fdw

  :white_check_mark: 18 packages built:

- freetds
- perlPackages.DBDsybase (perl5Packages.DBDsybase)
- pgloader
- php83Extensions.pdo_dblib
- php84Extensions.pdo_dblib
- phpExtensions.pdo_dblib (php85Extensions.pdo_dblib)
- postgresql14Packages.tds_fdw
- postgresql15Packages.tds_fdw
- postgresql16Packages.tds_fdw
- postgresql17Packages.tds_fdw
- postgresqlPackages.tds_fdw (postgresql18Packages.tds_fdw)
- nagiosPlugins.check_mssql_health
- python314Packages.pymssql
- rubyPackages.tiny_tds (rubyPackages_3_4.tiny_tds)
- rubyPackages_4_0.tiny_tds
- sqsh
- haskellPackages.odbc
- python313Packages.pymssql

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- rubyPackages_3_3.tiny_tds

  :x: 1 package failed to build:

- postgresql19Packages.tds_fdw

  :white_check_mark: 15 packages built:

- freetds
- haskellPackages.odbc
- nagiosPlugins.check_mssql_health
- perlPackages.DBDsybase (perl5Packages.DBDsybase)
- pgloader
- postgresql14Packages.tds_fdw
- postgresql15Packages.tds_fdw
- postgresql16Packages.tds_fdw
- postgresql17Packages.tds_fdw
- postgresqlPackages.tds_fdw (postgresql18Packages.tds_fdw)
- python313Packages.pymssql
- python314Packages.pymssql
- rubyPackages.tiny_tds (rubyPackages_3_4.tiny_tds)
- rubyPackages_4_0.tiny_tds
- sqsh
