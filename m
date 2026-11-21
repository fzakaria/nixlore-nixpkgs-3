From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-c-sharp: 0.23.5 -> 0.25.0
Date: Sat, 21 Nov 2026 01:22:19 +0000
Message-ID: <590052.c7055046592@nixpkgs.nixlore.dev>
In-Reply-To: <590052@nixpkgs.nixlore.dev>
References: <590052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590052#issuecomment-7055046592
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121012219.j9U7iadb6Y5EqxiEuUekDAB9xXMChNMeyxojaOeBbtg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590052`
Commit: [`c41234eee9da9757fcb03e7669381419da8e13e7`](https://github.com/NixOS/nixpkgs/commit/c41234eee9da9757fcb03e7669381419da8e13e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c41234eee9da9757fcb03e7669381419da8e13e7..pull/590052/head))
Merge: [`8e94432994ca9666d30f1496212c4d3098778a84`](https://github.com/NixOS/nixpkgs/commit/8e94432994ca9666d30f1496212c4d3098778a84)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44846767733/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fzwj8iwkvncmhxz7dsxp4iw5yyhc5zyg-steelix-0-unstable-2026-10-22 \
  /nix/store/239h2n9zdik266frvvx1svgc3y4f5h0d-evil-helix-20250915 \
  /nix/store/arm7bgwdj3hyravq1p4iqrdphczkvq6m-diffsitter-0.8.4 \
  /nix/store/rslhyf0jcaxpq67mrdnhisi23j9n6waa-python3.13-tree-sitter-c-sharp-0.24.0 \
  /nix/store/5598zbbj3z1z3gbr99s6k8ni739f2p0f-python3.14-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/y1zgiwcqalr9x8l64g8avwiif4903c7d-graphify-0.9.91-dist \
  /nix/store/nm49qw6jkc64rmbhwyv20nkh9i7h3wkh-helix-25.07.1 \
  /nix/store/f424dhbrpmq527n057zwsqy41inzm0a0-tree-sitter-c-sharp-0.24.0 \
  /nix/store/i7lh8i73h05gbv6lmcyhpfw0wd5x6dff-python3.14-tree-sitter-c-sharp-0.24.0 \
  /nix/store/gdhys6y8i23adm3zr11vl1gp8wnbzzcg-graphify-0.9.91 \
  /nix/store/pwnkwhyxd9sfkb20zflw1zrynaqs5q43-python3.13-tree-sitter-c-sharp-0.24.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vjndzlnn5dy3y6fb0zm02j6rfmqbf7l-helix-25.07.1 \
  /nix/store/zs3h2yi7amb7hpcssgd9h5vy4xh8fjjd-tree-sitter-c-sharp-0.24.0 \
  /nix/store/z3mgbxmq768qvcvdsid3nhikny4imh3h-graphify-0.9.91 \
  /nix/store/vyvxr695caqjlqf0kf3adcjjbv6ccii2-graphify-0.9.91-dist \
  /nix/store/1ynjnrh6dylmg5cvfy7gcjkm55wmbzrm-evil-helix-20250915 \
  /nix/store/yvf3nwsp6vry7wc8vir6w4rg1awl01v3-steelix-0-unstable-2026-10-22 \
  /nix/store/xyp0qfx6p1rwcz1r5gz5zsr81n4avzhw-diffsitter-0.8.4 \
  /nix/store/ba3nznbyx83833x0dngqjcai4286g9c2-python3.13-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/kb60pdn50dn95b2jqk9hzfxf7whrimia-python3.14-tree-sitter-c-sharp-0.24.0 \
  /nix/store/c3mfqz0iwgnqyqhw6b0v754kjsj0isyg-python3.14-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/54v6k53xbkb2cj6dx7a3czslshzw7l1m-python3.13-tree-sitter-c-sharp-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ms9ghw372ih7s5ijs45kqalzdgmm5pd-python3.13-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/gimgkwbsxz7yqss79qpzbxhl0gqsyc1l-helix-25.07.1 \
  /nix/store/im7x4zzc8pc9x44q10s8ccs9cjdlnjdp-steelix-0-unstable-2026-10-22 \
  /nix/store/kxf7lpw5kxmbg24482c0l6klxmg4byrf-evil-helix-20250915 \
  /nix/store/24cgvjj54bp2agmpjymnda36ypblikcf-tree-sitter-c-sharp-0.24.0 \
  /nix/store/hi9rg9i4jjprm22k4gc3nj9jvnmcx90p-python3.14-tree-sitter-c-sharp-0.24.0 \
  /nix/store/g9gljnnjd3x0697jmqxv434g3yvzbhd5-graphify-0.9.91-dist \
  /nix/store/v1dg0zk00z64gdk9x6njd0gvn74ydsm4-diffsitter-0.8.4 \
  /nix/store/6dxzsp00x7y2ksf8gxgwkk8lz3dh1l8p-python3.14-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/pc8k507sidyr97hnjgk68w7n2d5s3xyi-graphify-0.9.91 \
  /nix/store/9xdr5n2bakcp7p18q5pagsva64x79liy-python3.13-tree-sitter-c-sharp-0.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- evil-helix
- helix
- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-c-sharp
- python313Packages.tree-sitter-grammars.tree-sitter-c-sharp
- tree-sitter-grammars.tree-sitter-c-sharp
- graphify
- steelix

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- evil-helix
- helix
- diffsitter
- python314Packages.tree-sitter-grammars.tree-sitter-c-sharp
- python313Packages.tree-sitter-grammars.tree-sitter-c-sharp
- tree-sitter-grammars.tree-sitter-c-sharp
- graphify
- steelix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- diffsitter
- evil-helix
- graphify
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-c-sharp
- python314Packages.tree-sitter-grammars.tree-sitter-c-sharp
- steelix
- tree-sitter-grammars.tree-sitter-c-sharp
