From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-proto: 0-unstable-2026-03-15 -> 0.6.1-unstable-2026-12-22
Date: Fri, 23 Oct 2026 01:46:56 +0000
Message-ID: <559988.c6355409921@nixpkgs.nixlore.dev>
In-Reply-To: <559988@nixpkgs.nixlore.dev>
References: <559988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559988#issuecomment-6355409921
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023014656.suj3ASmPYNaA9BrpqrT2uCAq-7yZwbNNzDnlAUrjHeY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559988`
Commit: [`b595217b976bfafd8817430acbd6a56c428c3599`](https://github.com/NixOS/nixpkgs/commit/b595217b976bfafd8817430acbd6a56c428c3599) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b595217b976bfafd8817430acbd6a56c428c3599..pull/559988/head))
Merge: [`127ea6f41eb9c66d52cdbd7cf09cf9d2e9688711`](https://github.com/NixOS/nixpkgs/commit/127ea6f41eb9c66d52cdbd7cf09cf9d2e9688711)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39884470564/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h8x59fg75m3k3ympwlsym6klbsxymnyg-python3.13-tree-sitter-proto-0.6.0+unstable20261015 \
  /nix/store/2xddl2b2qwv7y355291924by81c1frkp-evil-helix-20250915 \
  /nix/store/3pvvaikjwzhyfzbv79lr47knwd7hgvj6-helix-25.07.1 \
  /nix/store/vghk6j2h3milgzchzbm1mlw0bzp9rs3m-python3.13-tree-sitter-proto-0.6.0+unstable20261015-dist \
  /nix/store/p4m80jr4d23si98iwfl7gav652n0cgn3-tree-sitter-proto-0.6.0-unstable-2026-10-15 \
  /nix/store/s6mqw0q28g63skyjr8zbqr9cwvj08cb0-python3.14-tree-sitter-proto-0.6.0+unstable20261015-dist \
  /nix/store/80p7iqvsh1zbhjxkwkbs0m459lp4kp2k-python3.14-tree-sitter-proto-0.6.0+unstable20261015 \
  /nix/store/jr6552sds7jbnvvgh3xwcz2kx9bvjnhn-steelix-0-unstable-2026-10-18 \
  /nix/store/wwdzj0486862gxij0fcyrlmah7ps2g45-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rh249xxqkb8fpq10mgggnvqvn2sc1i6w-python3.14-tree-sitter-proto-0.6.0+unstable20261015 \
  /nix/store/7gmkjgs2qkzcg8l85y2xw00kav6mmdj1-python3.13-tree-sitter-proto-0.6.0+unstable20261015-dist \
  /nix/store/86g7z0n6rhjqi0r00ydb9is3py9lvq2r-steelix-0-unstable-2026-10-18 \
  /nix/store/k35cc8xv3bnd3vp4v42fxxfp61l738al-diffsitter-0.8.4 \
  /nix/store/7qxfzcdxxclngpzn3hnhckycp717x6g8-tree-sitter-proto-0.6.0-unstable-2026-10-15 \
  /nix/store/mcg7hxl0x6rmydd9kny7n0kq2xx91qwl-evil-helix-20250915 \
  /nix/store/g1lbz3k54wavhnr8cspmzn1v284mzq85-python3.14-tree-sitter-proto-0.6.0+unstable20261015-dist \
  /nix/store/vb9c5sn5imr0c75a3jh9yg1k9r6rwr43-helix-25.07.1 \
  /nix/store/z8mk8lfdrawanjbkppky3j04g7sqwpxn-python3.13-tree-sitter-proto-0.6.0+unstable20261015
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4sjdf8g64092796wcggaar3x0kzg6qls-python3.14-tree-sitter-proto-0.6.0+unstable20261015 \
  /nix/store/p60516d4i111slmnqf9pj6pazknn6krk-python3.13-tree-sitter-proto-0.6.0+unstable20261015-dist \
  /nix/store/n5d3n98fbk9ab4gy1m5z5dd72pbc5vhq-helix-25.07.1 \
  /nix/store/lpzsk17f5x9wbsgs6pjm1jppxhsckfdd-steelix-0-unstable-2026-10-18 \
  /nix/store/xmlvf360iy2map0gygs2024cc769wfyw-evil-helix-20250915 \
  /nix/store/mp7w92f6x03d1cgzhghafw6dxfc8fzs3-diffsitter-0.8.4 \
  /nix/store/1qzn482n7d0azx7q4wdsbhjfms10qfgj-python3.14-tree-sitter-proto-0.6.0+unstable20261015-dist \
  /nix/store/qir8v9an8dksbzqpnnkswr832qmb0gci-python3.13-tree-sitter-proto-0.6.0+unstable20261015 \
  /nix/store/jriwbm6y8plcqlf68ax2sxyyq86gy8sx-tree-sitter-proto-0.6.0-unstable-2026-10-15
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-proto
- python313Packages.tree-sitter-grammars.tree-sitter-proto
- python314Packages.tree-sitter-grammars.tree-sitter-proto

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-proto
- python314Packages.tree-sitter-grammars.tree-sitter-proto
- python313Packages.tree-sitter-grammars.tree-sitter-proto

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-proto
- python314Packages.tree-sitter-grammars.tree-sitter-proto
- steelix
- tree-sitter-grammars.tree-sitter-proto
