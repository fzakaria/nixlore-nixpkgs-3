From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyoxigraph: 0.5.9 -> 0.5.14
Date: Sat, 24 Oct 2026 22:05:35 +0000
Message-ID: <539130.c6390112384@nixpkgs.nixlore.dev>
In-Reply-To: <539130@nixpkgs.nixlore.dev>
References: <539130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539130#issuecomment-6390112384
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024220535.GXLp6GSEV4NEqYmKhcW90WDpig2JbkDsOLGWTunNkrk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539130`
Commit: [`9f3d1208744fd9b2aa24f5298a8ebc27343a3d17`](https://github.com/NixOS/nixpkgs/commit/9f3d1208744fd9b2aa24f5298a8ebc27343a3d17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f3d1208744fd9b2aa24f5298a8ebc27343a3d17..pull/539130/head))
Merge: [`6938564e3a64b56afa3175563a46fc51f014c5aa`](https://github.com/NixOS/nixpkgs/commit/6938564e3a64b56afa3175563a46fc51f014c5aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40134712876/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8crjhpcpqmdwprafjmp531khbiq2pqlk-python3.13-spdx3-validate-0.0.7-dist \
  /nix/store/jbgxbhy37m2lmljf2y9z9wsjj15n3mjm-python3.14-pyshacl-0.40.1-dist \
  /nix/store/3cp42cs1wxfihnwplr83hxf5j04i1pmv-python3.14-pyoxigraph-0.5.13-dist \
  /nix/store/mzvvs6kv7wkca8llg8l4my8fdk48d6jh-python3.13-shacl2code-1.3.2-dist \
  /nix/store/wr82w99d3yv9wz20p9p10xlb2jf52i9y-sbom-cve-check-1.3.5-dist \
  /nix/store/siqb90hd0h54hlz7hyxfj6c2h6r27x9f-python3.13-pyoxigraph-0.5.13-dist \
  /nix/store/fk84wk8i5dx9pf941jg98a6m4d5f6mi4-python3.14-spdx3-validate-0.0.7 \
  /nix/store/pr0pbjjk2yvwn2rx5grm8faiibvh9hj6-python3.13-spdx-python-model-0.0.6-dist \
  /nix/store/0as0mwy618dw1mds1zxc9dai9sxhanxv-python3.13-pyshacl-0.40.1 \
  /nix/store/v9dan9b9rk17isa0h2q29j994ly897az-python3.13-spdx-python-model-0.0.6 \
  /nix/store/lzi8d0fxyhvm3klm9mbp5gxy3wazvxj3-python3.14-pyoxigraph-0.5.13 \
  /nix/store/wfzwivjabiwrf4wygvc1f6aii8qv3lng-python3.14-spdx-python-model-0.0.6-dist \
  /nix/store/jn51vrj796xgxx9vgh65754sk0xxg8b7-python3.13-spdx3-validate-0.0.7 \
  /nix/store/pf8whwvmy1k9djhdf615zrnv44fzr35x-python3.14-shacl2code-1.3.2 \
  /nix/store/6iinv609lrw6aq0cdkq293rh6j6nrlpw-python3.14-pyshacl-0.40.1 \
  /nix/store/k8shi4r45axhsyz4anwms7xa3z51q6gj-python3.14-spdx-python-model-0.0.6 \
  /nix/store/585nqf0gv1yr2dn6sijmxwcg0w3430ds-python3.14-spdx3-validate-0.0.7-dist \
  /nix/store/943v9bn63j4rd7v2jqnqdxh2lvkn37cw-python3.14-shacl2code-1.3.2-dist \
  /nix/store/07lidwanwryfcjimi7rl8q77kjxcw7l5-python3.13-pyoxigraph-0.5.13 \
  /nix/store/k008yh1a11wha55ljgqvd88h6ylr8kh1-sbom-cve-check-1.3.5 \
  /nix/store/c60wxmzmb00f8ibg6qmjdvw5pfq1pr87-python3.13-shacl2code-1.3.2 \
  /nix/store/1hmfb7h92p4qs00zimxg5mk0cis5q3qf-python3.13-pyshacl-0.40.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ha8x5hil36a5kyy0hr6nvaw7gsjc1lnb-python3.13-pyshacl-0.40.1-dist \
  /nix/store/fjc8i37b9cqn6x2hnivxvd7lsy0zyyw8-python3.13-shacl2code-1.3.2-dist \
  /nix/store/pq5i621271dm9zybrbz24qm5kbwvyl32-python3.13-spdx-python-model-0.0.6-dist \
  /nix/store/1qwbzhc4fn605518infvimvibig0yx3f-python3.13-pyshacl-0.40.1 \
  /nix/store/qflbc0wj09mg222b66wvxdbfmpnblcby-python3.13-shacl2code-1.3.2 \
  /nix/store/4rz0ywk504xzhayxzj7lkdz7amfi6rjz-python3.14-pyoxigraph-0.5.13-dist \
  /nix/store/r987cwckdy0y3vzbklwcv4481dmbi5f3-python3.13-spdx3-validate-0.0.7 \
  /nix/store/lsz29lfa7ljydg1yq4q5mls4yms6kdhq-python3.14-pyoxigraph-0.5.13 \
  /nix/store/0hcwgrl8x4r8n3m8vq0lcdv3q89skgxb-python3.13-spdx3-validate-0.0.7-dist \
  /nix/store/wzhwknm819ybv3rh4dh28r8bdh0griw0-python3.13-pyoxigraph-0.5.13-dist \
  /nix/store/4kz5y12gr3h2ja3hrawgmzdhzw9ry2r2-python3.13-spdx-python-model-0.0.6 \
  /nix/store/8ivj4al89d7c7r8ipv2kdmd5da7lzx1m-python3.13-pyoxigraph-0.5.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lnc5mvjlg6xmw5yd6c4rln15p117781y-python3.14-pyoxigraph-0.5.13 \
  /nix/store/90xdx40nkrdnay6xlrw9f82wihvy3xhs-python3.14-pyoxigraph-0.5.13-dist \
  /nix/store/dnkqjn0vhxqr99vmz5b376w4ga2g3s2f-python3.13-pyoxigraph-0.5.13 \
  /nix/store/68xx0wwd8rjn3saq0m69brwiq96whxpy-python3.13-pyoxigraph-0.5.13-dist
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.pyoxigraph
- python313Packages.shacl2code
- python313Packages.spdx3-validate
- python314Packages.pyoxigraph
- python313Packages.pyshacl
- python313Packages.spdx-python-model
- python314Packages.pyshacl
- python314Packages.spdx3-validate
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python314Packages.pyshacl
- python314Packages.spdx3-validate
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check

  :white_check_mark: 6 packages built:

- python313Packages.pyoxigraph
- python313Packages.pyshacl
- python313Packages.spdx3-validate
- python314Packages.pyoxigraph
- python313Packages.shacl2code
- python313Packages.spdx-python-model

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- python313Packages.pyshacl
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python313Packages.spdx3-validate
- python314Packages.pyshacl
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- python314Packages.spdx3-validate
- sbom-cve-check

  :white_check_mark: 2 packages built:

- python313Packages.pyoxigraph
- python314Packages.pyoxigraph
