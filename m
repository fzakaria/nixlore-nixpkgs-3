From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.redshift-connector: 2.1.13 -> 2.2.1
Date: Sun, 25 Oct 2026 14:58:26 +0000
Message-ID: <521804.c6399196460@nixpkgs.nixlore.dev>
In-Reply-To: <521804@nixpkgs.nixlore.dev>
References: <521804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521804#issuecomment-6399196460
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025145826.m8r66w8w49pG_u2CFpd8RgyuieVy-hlrVubBX2bEFMM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 521804`
Commit: [`67ce7faf76c37465b516ed792c16a7ef88eb8192`](https://github.com/NixOS/nixpkgs/commit/67ce7faf76c37465b516ed792c16a7ef88eb8192) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67ce7faf76c37465b516ed792c16a7ef88eb8192..pull/521804/head))
Merge: [`c3b8b6c4e11d81886382a1efad79ad5a8bbc1b14`](https://github.com/NixOS/nixpkgs/commit/c3b8b6c4e11d81886382a1efad79ad5a8bbc1b14)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40204397071/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dh20ijdpsympanww9nl5mmmjabsz50ci-python3.14-awswrangler-3.17.1 \
  /nix/store/mljk1aj8vlbws2hz41fxsxix4ypc0c41-python3.14-awswrangler-3.17.1-dist \
  /nix/store/drlahjn0yn8bxksh1iynhz1hnrrx3rh4-python3.13-awswrangler-3.17.1-dist \
  /nix/store/spm9w79zbh42y6idd0q62dnc1l7sx8q4-python3.14-redshift-connector-2.2.0 \
  /nix/store/xi77fzpq0kaza6wj4d7ckb1w47vpfkfa-python3.14-redshift-connector-2.2.0-dist \
  /nix/store/i46dmxyzyix47awpd50qyvibqq4a6nsy-python3.13-awswrangler-3.17.1 \
  /nix/store/gvzbj7fdb48grqkn2vkp62b9g3sq48vm-python3.13-redshift-connector-2.2.0 \
  /nix/store/9pkk0li4lgimjkxnylqi6il0z4fgyndq-python3.13-redshift-connector-2.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2j83zjinp9kvv72s29p3lr72chwxgljl-python3.13-awswrangler-3.17.1-dist \
  /nix/store/wzzx0z4z9rgsbphn1ssrh4gncjlc9xzb-python3.14-redshift-connector-2.2.0 \
  /nix/store/zkvhcmmapnbrhhci70vcmizqhyabd6sx-python3.13-redshift-connector-2.2.0 \
  /nix/store/wbff6av9yyb2z0fl0ib3w1rdnz8w95cf-python3.13-awswrangler-3.17.1 \
  /nix/store/31yhj1sjhzsrza4kl5h3k26n392b1w3s-python3.13-redshift-connector-2.2.0-dist \
  /nix/store/lh09q02c9m3rf7gnlkmy9hrmjnzgw5xn-python3.14-redshift-connector-2.2.0-dist \
  /nix/store/sw6zax9laq19ahgivfn87j8zjvpwqmx8-python3.14-awswrangler-3.17.1 \
  /nix/store/wmknlxmjrzv96785nlp7f0imqaxshc25-python3.14-awswrangler-3.17.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x617np258fl4p408fg65czqb7jkgikkv-python3.13-redshift-connector-2.2.0-dist \
  /nix/store/4mh6sr3aw8lvp1961niswc8x7bs9j2h7-python3.13-awswrangler-3.17.1 \
  /nix/store/hq4vrxkym1a3jjv0zg6v51w5vlll7ygf-python3.14-awswrangler-3.17.1 \
  /nix/store/s52gfqsacjqip33a86b5rrh50k0b9dyy-python3.14-redshift-connector-2.2.0-dist \
  /nix/store/7zvqr7gxsq8n165x5icavhqgglxj9m46-python3.13-redshift-connector-2.2.0 \
  /nix/store/ymxsbzd4bmln3n5n6pv29wxvx7crmksw-python3.13-awswrangler-3.17.1-dist \
  /nix/store/k19ia2a8xb7mqf8jsg02blj29y3dklxa-python3.14-redshift-connector-2.2.0 \
  /nix/store/mahh66cy1nsjpdcwyarpqvazyvib5mpa-python3.14-awswrangler-3.17.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.dbt-redshift

  :white_check_mark: 4 packages built:

- python313Packages.redshift-connector
- python314Packages.redshift-connector
- python313Packages.awswrangler
- python314Packages.awswrangler

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.dbt-redshift

  :white_check_mark: 4 packages built:

- python313Packages.redshift-connector
- python314Packages.redshift-connector
- python314Packages.awswrangler
- python313Packages.awswrangler

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.dbt-redshift

  :white_check_mark: 4 packages built:

- python313Packages.awswrangler
- python313Packages.redshift-connector
- python314Packages.awswrangler
- python314Packages.redshift-connector
