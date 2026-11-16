From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elastic-transport_9: 9.2.1 -> 9.6.2
Date: Mon, 16 Nov 2026 23:16:43 +0000
Message-ID: <588839.c6932291739@nixpkgs.nixlore.dev>
In-Reply-To: <588839@nixpkgs.nixlore.dev>
References: <588839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588839#issuecomment-6932291739
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116231643.7d6_KirntBk5MqFWAq32STTZc9zVFIjFxCLktMFaDYs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588839`
Commit: [`86f1388448f694887c387e2465c99762e8acbf9b`](https://github.com/NixOS/nixpkgs/commit/86f1388448f694887c387e2465c99762e8acbf9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86f1388448f694887c387e2465c99762e8acbf9b..pull/588839/head))
Merge: [`1e817bf63a26435202f1f4e10b7515a801585484`](https://github.com/NixOS/nixpkgs/commit/1e817bf63a26435202f1f4e10b7515a801585484)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43976814295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xai7nqxrill5vbnr2dw1bqqgyf15cp5-python3.14-elastic-transport-9.4.3-dist \
  /nix/store/2lalwp6dcmm53p3qbimy7ql7303wc9jy-python3.13-elasticsearch9-9.3.0 \
  /nix/store/yvzxzvfiyn61xs5gcl3lzqcma1lav8ys-python3.14-elasticsearch9-9.3.0-dist \
  /nix/store/n09qfnz25cd5ks1nckg0mc949wdrj73b-python3.13-elasticsearch9-9.3.0-dist \
  /nix/store/0vb50hqcgdii7aipi6ikcnb4kxzjvzfv-python3.14-elasticsearch9-9.3.0 \
  /nix/store/yggzwh54fdgxfsz3h0d3904mg9cnihvs-python3.13-es-client-9.0.2 \
  /nix/store/nf6v1pg35hs32snzhidw870j51zfvv2c-python3.14-es-client-9.0.2 \
  /nix/store/8xqdhzi2yv47c1m3mkv4zxqy2i93g308-python3.14-es-client-9.0.2-dist \
  /nix/store/x0h7lh77czw5hx5szx3aj6vmiy4g7zvp-python3.13-elastic-transport-9.4.3 \
  /nix/store/rn0whv1fp8960akz2ic6gb8l06g21vv8-python3.13-es-client-9.0.2-dist \
  /nix/store/3jdxyvar4r6sqyzq58xgbi5d9js5gqnd-python3.13-elastic-transport-9.4.3-dist \
  /nix/store/2q66vv638r9br82rrj0k8k1sm8zsyi91-python3.14-elastic-transport-9.4.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fhki5kls2wy9ylw8garbk5l8kb4vkrgd-python3.14-es-client-9.0.2-dist \
  /nix/store/9m0qmh9lrqls3w1zwdkd2ljmxhlaa5wf-python3.13-es-client-9.0.2-dist \
  /nix/store/fx05pwbxi76vh92b4r1m7mh92qlq4gxs-python3.14-elastic-transport-9.4.3 \
  /nix/store/n1qcp8449b3qfhh7yq1xvv63pa8b1haz-python3.14-es-client-9.0.2 \
  /nix/store/cxi48s5xqswbqsznr711nvgbp853dwy4-python3.14-elastic-transport-9.4.3-dist \
  /nix/store/3002bhmd0kfdlzk21jss7a7wli2q1awb-python3.13-elasticsearch9-9.3.0-dist \
  /nix/store/q7q7bjbhym6z46h5yka3f1h8mi78q6ag-python3.13-elastic-transport-9.4.3-dist \
  /nix/store/7wi05c5vi26rasx47h85w2wz8mijlx5i-python3.14-elasticsearch9-9.3.0 \
  /nix/store/n6v4ilj86sp3vl77jgrk0zfsi8ff34f9-python3.13-es-client-9.0.2 \
  /nix/store/36ybxmkdsg1xp588cndgz7jq6c7a72vw-python3.13-elasticsearch9-9.3.0 \
  /nix/store/rgw4bjbnaha0dqf9i5igxbrsrzf6yk4a-python3.13-elastic-transport-9.4.3 \
  /nix/store/v2wxn4cwzvmqw643mpxa963nv6lq0r9v-python3.14-elasticsearch9-9.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.elastic-transport_9
- python313Packages.elasticsearch9
- python313Packages.es-client
- python314Packages.elastic-transport_9
- python314Packages.elasticsearch9
- python314Packages.es-client

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.elastic-transport_9
- python313Packages.elasticsearch9
- python313Packages.es-client
- python314Packages.elastic-transport_9
- python314Packages.elasticsearch9
- python314Packages.es-client

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python313Packages.elastic-transport_9
- python313Packages.elasticsearch9
- python313Packages.es-client
- python314Packages.elastic-transport_9
- python314Packages.elasticsearch9
- python314Packages.es-client
