From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.5.18 -> 1.6.6
Date: Sat, 31 Oct 2026 06:22:22 +0000
Message-ID: <553483.c6540034210@nixpkgs.nixlore.dev>
In-Reply-To: <553483@nixpkgs.nixlore.dev>
References: <553483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553483#issuecomment-6540034210
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031062222.BoJ2rnlX7qf3MVuTfK8YvdVGZ9lJUbmATw4I4ux9-Zs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 553483`
Commit: [`ede53f27d6fd679c5a6dda58392afb645cfff517`](https://github.com/NixOS/nixpkgs/commit/ede53f27d6fd679c5a6dda58392afb645cfff517) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ede53f27d6fd679c5a6dda58392afb645cfff517..pull/553483/head))
Merge: [`a3763dc40732b8a037ad72d05d1416ffc546d557`](https://github.com/NixOS/nixpkgs/commit/a3763dc40732b8a037ad72d05d1416ffc546d557)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41175462425/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6h5vbs5f2bgvmb951ldagg1pvhp48qxk-php-pdo_dblib-8.5.12-dev \
  /nix/store/1jqksf8w6d0yp2d925gh8k4843lzr2gf-perl5.42.3-DBD-Sybase-1.23 \
  /nix/store/j6nb5p8kja1fwyj7rr1gyja68gap6lh3-odbc-0.3.0 \
  /nix/store/nckjsjnr6ijip4i7vg85l4nd87n8m210-python3.13-pymssql-2.3.13-dist \
  /nix/store/787fqkjpga94f00v3zrqzh2ry57mvdlk-php-pdo_dblib-8.6.0RC4-dev \
  /nix/store/4rmy73491b3ly36645wjh0fj4hh6vy4m-python3.14-pymssql-2.3.13-dist \
  /nix/store/v2mp24cbi247gv2dj0ri4idnj7h2d1rw-python3.14-pymssql-2.3.13 \
  /nix/store/wznwmqgl4kkp6ag487w1ipa2wgv0xyld-php-pdo_dblib-8.5.12 \
  /nix/store/20f8zf6mbgsqjbihis20wl1h7kipsz0q-perl5.42.3-DBD-Sybase-1.23-devdoc \
  /nix/store/1fjxdaggy7890h67hkyc6y9cba9ihaxw-php-pdo_dblib-8.6.0RC4 \
  /nix/store/q9xg792gcsx3b0mj5c18md7ajc0g31ns-freetds-1.5.20 \
  /nix/store/6ggm6v6z4cgvws0f66arf72jm011hjdl-pgloader-3.6.9 \
  /nix/store/4w5f970px1s7z17n340z7wniq3r72pqs-check-mssql-health-2.7.7 \
  /nix/store/r67ljsc5am3w8z5hj78myb8d6xylm1bc-ruby3.4-tiny_tds-3.3.0 \
  /nix/store/89y4nw32r286giywp4i4mj0323vxz9v7-python3.13-pymssql-2.3.13 \
  /nix/store/srpyd1r56m4bcqz9rg1sgpcqprdqmdg1-php-pdo_dblib-8.3.36 \
  /nix/store/8hk2vqcvsm8gi4kwp6wabvcw7249yhqd-sqsh-2.5.16.1 \
  /nix/store/ncimsfyir801c2biwl8akgi08xsd7vib-tds_fdw-2.0.5 \
  /nix/store/78xvscgx90hacycnsxlhlzd3w67bkplb-php-pdo_dblib-8.4.27-dev \
  /nix/store/9rvhrgx7j14yvljj0fhr6xa7xh8i0szk-php-pdo_dblib-8.3.36-dev \
  /nix/store/4iqpn0g937w9925qig9p2k3yawmypwny-tds_fdw-2.0.5 \
  /nix/store/x82yjw12jcr5dfp2g0516hqcx5jvfa0j-tds_fdw-2.0.5 \
  /nix/store/0lwic94dwmcfrrbwmk8d41ffk5hyr4pp-tds_fdw-2.0.5 \
  /nix/store/rwcd53h0jqsh4p9rj67fzin64wr6hs76-ruby4.0-tiny_tds-3.3.0 \
  /nix/store/1fcrjglsmndmlk19cqpsdvzfcv09cq0m-tds_fdw-2.0.5 \
  /nix/store/j3xfhvzs84fc8dhl9w3dnfy4mrcs90ws-odbc-0.3.0-doc \
  /nix/store/nfwsp8das710qb518iavnnvbfjs2ijkd-heidisql-12.20 \
  /nix/store/q55h0rhy39l5913hnqnx1zpwmnxabwiz-php-pdo_dblib-8.4.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ad4rlzzwmj5bc2ynhhng00kaalwmj300-php-pdo_dblib-8.4.27-dev \
  /nix/store/n557q1gq2fq0v5z6my2rj3kvx7draz2d-php-pdo_dblib-8.6.0RC4-dev \
  /nix/store/jv0f7rqszy6v0mzknn0gpvpp7fsrr8jf-python3.14-pymssql-2.3.13 \
  /nix/store/iavwy882i6na1ybxzj170bskv4qrd9vn-ruby3.4-tiny_tds-3.3.0 \
  /nix/store/hzrgi14fhvkzgrp8001dijsg2crxdiyw-tds_fdw-2.0.5 \
  /nix/store/gvn3j1x5gf78w3yldmg3h5kbvyays78m-ruby4.0-tiny_tds-3.3.0 \
  /nix/store/ky1vnpkfq9mhbdv2j9c4li79ylf28iiz-freetds-1.5.20 \
  /nix/store/hb3ky3c5cwis979licdzza4g7mk2nn8n-tds_fdw-2.0.5 \
  /nix/store/qwi0v4dzgyz9glbww2kx23np58gy5dmr-php-pdo_dblib-8.6.0RC4 \
  /nix/store/gw147jnsr22m60mia7qr4iv9c18q5ybn-php-pdo_dblib-8.5.12 \
  /nix/store/kibyvakhqdzx4ck8ii5f996i3b6mydck-check-mssql-health-2.7.7 \
  /nix/store/avm9a3c5h9fkn2g1vzl7jdpbs95c1v1c-php-pdo_dblib-8.3.36-dev \
  /nix/store/arbckln4s5rd7ndpxnqzcmk92s1jc80y-php-pdo_dblib-8.5.12-dev \
  /nix/store/v32cbjsb3hccs2xcdbigxys3hzs10x1h-perl5.42.3-DBD-Sybase-1.23-devdoc \
  /nix/store/2dn90b05yzpnjgc7qz51s7j1v7w3b4p8-tds_fdw-2.0.5 \
  /nix/store/y266bzmq9hmfpfp6z6ypayyp8if3fczn-odbc-0.3.0-doc \
  /nix/store/c8hyf15iy9vry6icmhxr03x4ww399r93-python3.13-pymssql-2.3.13 \
  /nix/store/yilzm0nj86gvkl2kq97ybr4ckmp4y3mk-pgloader-3.6.9 \
  /nix/store/zshs1627bm4vmg7k48dr83p6dah9g8vf-odbc-0.3.0 \
  /nix/store/02pw4b0qxrpxka943km9609hrp00lvxz-php-pdo_dblib-8.3.36 \
  /nix/store/pwif4xvdwgxbsm08jlgzy9mk70s53zf9-python3.14-pymssql-2.3.13-dist \
  /nix/store/0vp5swdlqzqfws2wa5wsbicnnbd08w7q-tds_fdw-2.0.5 \
  /nix/store/1jzkw6lqlxqi7p0m80ik3j5q2k9mc2qp-php-pdo_dblib-8.4.27 \
  /nix/store/x66959paz3596zxvjjbs0mk20p1q6h4l-python3.13-pymssql-2.3.13-dist \
  /nix/store/gahk5gwq167p9ihdmiyfzxvn9b4pxxf0-perl5.42.3-DBD-Sybase-1.23 \
  /nix/store/ajpwpzf710hq60bnisy1jmb0m3ykylsr-tds_fdw-2.0.5 \
  /nix/store/b6ih9z7fkffrl2f7jpxnkwc8lwhv6mfr-sqsh-2.5.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fy4lhd39zh81sji91ky33ahsmr3gwyzp-ruby4.0-tiny_tds-3.3.0 \
  /nix/store/mhlxn48hiqfpdamlsbzai72z2xj0sglq-python3.13-pymssql-2.3.13-dist \
  /nix/store/vys8n77sivyan48g79yr2lf5fvs05whh-freetds-1.5.20 \
  /nix/store/6xvwsvq7ihp80ncyfpv4rl8cqzwfhabn-tds_fdw-2.0.5 \
  /nix/store/6s7a2sw9g9bd179zqw8x6zica031cplp-python3.14-pymssql-2.3.13 \
  /nix/store/bwsfnh073mv65cbxj7zi4fyghk3ky88h-pgloader-3.6.9 \
  /nix/store/23hbn42dx6jdkry7gbl705sn8gcnjmk8-odbc-0.3.0-doc \
  /nix/store/j4ab5dzps226r2h8vg9q5mz0lp0rpc8c-sqsh-2.5.16.1 \
  /nix/store/qrxljpg28n5fcjapnpch077xv3d839ki-tds_fdw-2.0.5 \
  /nix/store/123k473bipgxr4bwsprxk5frhq7z8ihr-perl5.42.3-DBD-Sybase-1.23 \
  /nix/store/fypw6sfpj5w5pn2i073zsgymjg57mwjp-tds_fdw-2.0.5 \
  /nix/store/ziw0wlzqld03pyblzpcgb9yriqy8ar9c-python3.13-pymssql-2.3.13 \
  /nix/store/lmds0alr6vzvglp3lnccb65fid5zb3wz-perl5.42.3-DBD-Sybase-1.23-devdoc \
  /nix/store/ggk0zbvryk1f88qwzyva86nm1fj8cgwl-tds_fdw-2.0.5 \
  /nix/store/qlhl5nal2b4fr4m1v30dl1isl8x1rzfd-ruby3.4-tiny_tds-3.3.0 \
  /nix/store/xa303hvckln3zzi3h6mfh6pglr9py9l5-odbc-0.3.0 \
  /nix/store/cy4r4jam9r84xmynywlbsq2l9ic3xb5g-python3.14-pymssql-2.3.13-dist \
  /nix/store/mcpps1zsyczzvxsh4dbd453a3l0sb4a4-tds_fdw-2.0.5 \
  /nix/store/llyn1fr6c1rp8p0mlrr0hfxmwxhcs28i-check-mssql-health-2.7.7
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.tds_fdw

  :white_check_mark: 20 packages built:

- freetds
- nagiosPlugins.check_mssql_health
- perlPackages.DBDsybase (perl5Packages.DBDsybase)
- pgloader
- php83Extensions.pdo_dblib
- php84Extensions.pdo_dblib
- phpExtensions.pdo_dblib (php85Extensions.pdo_dblib)
- php86Extensions.pdo_dblib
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

  :x: 1 package failed to build:

- postgresql19Packages.tds_fdw

  :white_check_mark: 19 packages built:

- freetds
- perlPackages.DBDsybase (perl5Packages.DBDsybase)
- pgloader
- nagiosPlugins.check_mssql_health
- php83Extensions.pdo_dblib
- phpExtensions.pdo_dblib (php85Extensions.pdo_dblib)
- php86Extensions.pdo_dblib
- php84Extensions.pdo_dblib
- postgresql15Packages.tds_fdw
- haskellPackages.odbc
- postgresql14Packages.tds_fdw
- postgresql16Packages.tds_fdw
- postgresql17Packages.tds_fdw
- postgresqlPackages.tds_fdw (postgresql18Packages.tds_fdw)
- python314Packages.pymssql
- python313Packages.pymssql
- rubyPackages_4_0.tiny_tds
- sqsh
- rubyPackages.tiny_tds (rubyPackages_3_4.tiny_tds)

---
### `aarch64-darwin` (sandbox = true)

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
