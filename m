From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.10.29 -> 2026.12.10
Date: Fri, 13 Nov 2026 08:28:37 +0000
Message-ID: <587248.c6847983723@nixpkgs.nixlore.dev>
In-Reply-To: <587248@nixpkgs.nixlore.dev>
References: <587248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587248#issuecomment-6847983723
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113082837.hEbSIQzc_-gt3D-KwXQ7n10xHFXJkNp8PTn-9VA7H_c@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587248`
Commit: [`375152f5a5c5109bf4b5a6a6d431f23daa3b979a`](https://github.com/NixOS/nixpkgs/commit/375152f5a5c5109bf4b5a6a6d431f23daa3b979a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/375152f5a5c5109bf4b5a6a6d431f23daa3b979a..pull/587248/head))
Merge: [`4414f2b4a3601dfcdd45be7565cdffad20193a5c`](https://github.com/NixOS/nixpkgs/commit/4414f2b4a3601dfcdd45be7565cdffad20193a5c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43391216697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bn0qwbfz2zq0n7ibkvwfqrdkkvzzzpy1-diffsitter-0.8.4 \
  /nix/store/3pndcwacj0krhg1j17rczx4hfay710h8-tree-sitter-sshclientconfig-2026.11.12 \
  /nix/store/ysf4kak4g2a4mlf8sa0m609wd8vafjxv-evil-helix-20250915 \
  /nix/store/ri7kvdsxq4ja7ssamgglhyaizj12vbdg-helix-25.07.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bh3xnfvllqxw44hlkg8y59kh8f99a91-evil-helix-20250915 \
  /nix/store/5dabala2idr4clccbx5wxg0wb7vambrx-helix-25.07.1 \
  /nix/store/69nnnjn1k0l72dcn1zpc2h0j334yl7ci-tree-sitter-sshclientconfig-2026.11.12 \
  /nix/store/kvcfjk0gx54bciyrppng6yyjj5llxids-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mhvm43gdrcfvcpdy745bylbl5lhzzyp-helix-25.07.1 \
  /nix/store/cmlgli3z5wrarq7816r9lmy1vh820hhw-evil-helix-20250915 \
  /nix/store/3yphnfnbvmaa85qxhn95li6k4c54a0fr-diffsitter-0.8.4 \
  /nix/store/p80lxfgd78ys0l5y1snjyg7pk1q1dsaq-tree-sitter-sshclientconfig-2026.11.12
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- evil-helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
- helix
- diffsitter

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- evil-helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
- helix
- diffsitter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- diffsitter
- evil-helix
- helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
