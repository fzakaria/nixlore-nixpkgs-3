From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pbs-installer: 2026.12.01 -> 2026.12.15
Date: Sat, 31 Oct 2026 12:58:36 +0000
Message-ID: <491308.c6543666175@nixpkgs.nixlore.dev>
In-Reply-To: <491308@nixpkgs.nixlore.dev>
References: <491308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491308#issuecomment-6543666175
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031125836.T2cGGJICzJuG08oLKLomY5-r6Vae7Ce1ZMVzcZbv14k@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 491308`
Commit: [`e7a19b2f265e7e9564c810ddde6d388ac7a9652c`](https://github.com/NixOS/nixpkgs/commit/e7a19b2f265e7e9564c810ddde6d388ac7a9652c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7a19b2f265e7e9564c810ddde6d388ac7a9652c..pull/491308/head))
Merge: [`2cc3a215fa57b2e186e50e1d45ac262b2e71c435`](https://github.com/NixOS/nixpkgs/commit/2cc3a215fa57b2e186e50e1d45ac262b2e71c435)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41201513193/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqfrybngf39xzhscbkcfz0rm44qnf5zw-python3.13-pbs-installer-2026.10.26 \
  /nix/store/vy1c4ymjd87y3kbigm4waqz7p1wp7fwj-python3.14-poetry-plugin-up-0.9.0 \
  /nix/store/3i5v35b0423h441ds68617bb0jkc1z70-python3.14-poeblix-0.10.0 \
  /nix/store/s9s53klc3mhq632rdw7hyyd64vjd755c-python3.14-pbs-installer-2026.10.26 \
  /nix/store/xgai2mriccnavxqgp28a246fapyjidfq-pdm-2.27.0 \
  /nix/store/pzpmp1w826xw0ar8vkasrjy6ha9di2al-python3.14-poetry-plugin-migrate-0.2.1-dist \
  /nix/store/9x3vrh8qxgc1j4265vnxqkpd13az697y-python3.14-poetry-2.5.1-dist \
  /nix/store/l5vgp3mns8f41i445hzvzb6f92wmmzhj-python3.13-pbs-installer-2026.10.26-dist \
  /nix/store/la74k2r4j7kgza17s53d85fgp8knwbfn-python3.14-poetry-plugin-up-0.9.0-dist \
  /nix/store/wykmvcqxqw05qbbmp6la1kqjmgrb66ps-python3.14-poetry-plugin-export-1.10.1-dist \
  /nix/store/cwp010k4mzcl4xjiyjdfqqxqzb9v0sbk-python3.14-poetry-2.5.1 \
  /nix/store/gk1ydp18fdyzqsm21dcpx78fcn0inz4n-python3.14-poeblix-0.10.0-dist \
  /nix/store/75d579b1px9l4cvz44dlgndmkd4pd9k7-python3.14-pbs-installer-2026.10.26-dist \
  /nix/store/c1kcg8g2cvrsvkmzfnnv86s62b1z4vqg-python3.14-poetry-plugin-export-1.10.1 \
  /nix/store/vmh64p7g0x79k63ashrnj0773gh518gs-python3.14-poetry-plugin-shell-1.0.1 \
  /nix/store/shc7qnj0kf0ajpynmnpd6svrh1jmgmai-pdm-2.27.0-dist \
  /nix/store/097qg8081p64k0x69s3z87cbjz0ww93x-python3.14-poetry-plugin-migrate-0.2.1 \
  /nix/store/z06wgdvfa4fb5dmd53xpws76k8kdfyjp-python3.14-poetry-plugin-shell-1.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/55wv0jq0v890clvfhwkh156v55gk44p5-python3.14-poeblix-0.10.0-dist \
  /nix/store/01vyinpcjcv8m54cmh81mllc89887xi7-python3.14-pbs-installer-2026.10.26 \
  /nix/store/kj2kvq16b9lb87amncmbrsq4nk0sb0x3-python3.14-poeblix-0.10.0 \
  /nix/store/j6xvjsls63sj7qaf694y18yq82znl8fj-python3.14-poetry-2.5.1 \
  /nix/store/h0kwgiqn5438vw1arpf1sjriz53r6vq1-pdm-2.27.0-dist \
  /nix/store/wr08q58p1h50xninkh3s3mhgarnkrd83-python3.14-poetry-plugin-shell-1.0.1-dist \
  /nix/store/66dlgwxa11ja90ymvsh85hfpm506k4jl-python3.14-poetry-plugin-export-1.10.1 \
  /nix/store/l4g99sfbzr3gazy5dnbci542kz3d9zsw-python3.14-poetry-plugin-migrate-0.2.1-dist \
  /nix/store/d4jsxbss74bp6msya8i7680fp1sb7vyv-python3.13-pbs-installer-2026.10.26 \
  /nix/store/sjac7zd5xqjhy7mhgc74322g8yh148l9-pdm-2.27.0 \
  /nix/store/yfbnmcaipmcgyvk56iyd7ldjh3rq36r7-python3.14-poetry-2.5.1-dist \
  /nix/store/ypyl2jqzb9bavvvd2bd99pg4qid01j7p-python3.14-poetry-plugin-up-0.9.0-dist \
  /nix/store/pamcfshhd4xrkjg6kmdj4mvwx48viiwr-python3.13-pbs-installer-2026.10.26-dist \
  /nix/store/nyh3s5k31crgd3b5wn70s1iqqq7ff2ss-python3.14-poetry-plugin-export-1.10.1-dist \
  /nix/store/wmw6rwic3asfcxsyq8bcpyrnim7lx5ba-python3.14-poetry-plugin-migrate-0.2.1 \
  /nix/store/gsa497sskh7kp6997kmch9lpavwiyp4y-python3.14-pbs-installer-2026.10.26-dist \
  /nix/store/ayl160a6jl4yib7jdr88v2hpjixp55q0-python3.14-poetry-plugin-up-0.9.0 \
  /nix/store/iiadf7wmskmnbb1rav79a7iz2jsa279d-python3.14-poetry-plugin-shell-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx0sq4gj5qi0jn5y7il7z9xxlzd5m70i-pdm-2.27.0-dist \
  /nix/store/4y47qpl08swzkj34pycrr1xjv35xfqd2-python3.14-poeblix-0.10.0-dist \
  /nix/store/dcq2327dds7rgv8smyy7xmjfr70ngwwk-python3.14-poetry-2.5.1-dist \
  /nix/store/pqq6r35qhxrzgbdbh5fvrz59gingfj7g-python3.14-poetry-plugin-export-1.10.1-dist \
  /nix/store/6zj9r1l4plq5ncldjbv5xp2dvii4pcdl-python3.14-poetry-plugin-shell-1.0.1-dist \
  /nix/store/gd7a05fqy80a6xzhgl9g2vq9nfdspfn4-python3.14-poetry-plugin-up-0.9.0-dist \
  /nix/store/ng7na0gnfb7kcwaqxxskw9w2blrjx2mi-python3.14-poetry-plugin-migrate-0.2.1-dist \
  /nix/store/9phls3p9x09ahqha1b209p8032095wn6-python3.14-poetry-plugin-shell-1.0.1 \
  /nix/store/z997jr4v0r9hfz2rpazikwxqvb8h2z88-python3.14-poeblix-0.10.0 \
  /nix/store/n25wkah9rnsrla1cqz2phymyh0532a43-python3.14-poetry-plugin-export-1.10.1 \
  /nix/store/y4w33gh4kpvkcsh3h4fqv9sbak5jbvms-python3.14-pbs-installer-2026.10.26-dist \
  /nix/store/pcasmpl6fnl4n6ydfz062v1ri4rfyn47-python3.13-pbs-installer-2026.10.26 \
  /nix/store/nvjqwal5whx57dhvixc0bfmrkk2bnrcg-python3.14-poetry-2.5.1 \
  /nix/store/6pjf0nislvb5qk57siidjzdhb3m3ycwk-python3.14-pbs-installer-2026.10.26 \
  /nix/store/0pjvf9bzgkinxy1l26jfbbzq4xj7an6m-pdm-2.27.0 \
  /nix/store/1w0pv3wj2z8ksvj9k63pckz8v2h6cdg4-python3.13-pbs-installer-2026.10.26-dist \
  /nix/store/4289kjnwniwjajvag4i9swsqlcrjqz02-python3.14-poetry-plugin-up-0.9.0 \
  /nix/store/8lk5gfsgp4rz8g1xmy2qlmq9jxy4kmj7-python3.14-poetry-plugin-migrate-0.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- poetry
- python314Packages.pbs-installer
- python313Packages.pbs-installer
- pdm

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- poetry
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-up
- python314Packages.pbs-installer
- python313Packages.pbs-installer
- pdm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- pdm
- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- python313Packages.pbs-installer
- python314Packages.pbs-installer
