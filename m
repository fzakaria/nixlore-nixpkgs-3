From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-outlook: 5.9.1 -> 5.9.6
Date: Sat, 31 Oct 2026 09:54:23 +0000
Message-ID: <500077.c6541926450@nixpkgs.nixlore.dev>
In-Reply-To: <500077@nixpkgs.nixlore.dev>
References: <500077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500077#issuecomment-6541926450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031095423.VB1DggmVmaoU5LUEQHdkOgUivDHevmxtygYvRd_rlD4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 500077`
Commit: [`44781429d4048800b139f83ffb8d970669cb404f`](https://github.com/NixOS/nixpkgs/commit/44781429d4048800b139f83ffb8d970669cb404f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44781429d4048800b139f83ffb8d970669cb404f..pull/500077/head))
Merge: [`d083837e26e5c88c80b6a1512f142024ec0c0b0d`](https://github.com/NixOS/nixpkgs/commit/d083837e26e5c88c80b6a1512f142024ec0c0b0d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41188443748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7f9i1y807a9wg9a599dj608bh6hihyl-git-protonmail-5.9.5 \
  /nix/store/af0zchgsza0m18bqmjq69b5j1r3h9777-git-msgraph-5.9.5 \
  /nix/store/sf3zgs0crhigj1m0i1rc0rx2x6s2ac17-git-credential-gmail-5.9.5 \
  /nix/store/33rw1cr97sy1kbr39a855daa43vwdfld-git-credential-email-5.9.5 \
  /nix/store/17vzsrvmvvg7iz7q63wwgibc7alp1p73-git-credential-aol-5.9.5 \
  /nix/store/vjzq3dwapvyqphib8divy1cp942ys7ls-git-credential-yahoo-5.9.5 \
  /nix/store/a5grysdfygyhg3imw0sajwcg0gyxcwj2-git-credential-outlook-5.9.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pw9ax525lp3bfiqdkf4rky2z4x1zmpx0-git-credential-email-5.9.5 \
  /nix/store/vws6kcqi7w5psbqqpnbcj37712f4l41g-git-credential-gmail-5.9.5 \
  /nix/store/v269s5hxpaf6k4n3a30a16q7mywl76ax-git-credential-yahoo-5.9.5 \
  /nix/store/hiz48ixywfglqcsr7l1ljj7dlxvkl4ks-git-credential-aol-5.9.5 \
  /nix/store/9hy15fc990a6cw7lfdwqdbia0w5rzl4p-git-protonmail-5.9.5 \
  /nix/store/6p99k8kvv9xwissz5hx32divhgd7zq85-git-msgraph-5.9.5 \
  /nix/store/3ymws7as9la99in4k06mv7sais1dcwz8-git-credential-outlook-5.9.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pizsp6s3yf5pfj6hm7ag0njbbvqd30nn-git-credential-outlook-5.9.5 \
  /nix/store/igfbxyir00hjgnnlaiz2j24xa6q4cnxc-git-msgraph-5.9.5 \
  /nix/store/ba17ksidr02kgldb41sy8njymvada6mn-git-credential-yahoo-5.9.5 \
  /nix/store/xdn1a5bndamcp0xifjipfygh97y78ywv-git-credential-aol-5.9.5 \
  /nix/store/1iqv95sz96ran66629yfcvwrssmclx7w-git-credential-gmail-5.9.5
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
- git-credential-aol
- git-protonmail
- git-credential-email

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
- git-credential-aol
- git-protonmail
- git-credential-email

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- git-credential-email
- git-protonmail

  :white_check_mark: 5 packages built:

- git-credential-aol
- git-credential-gmail
- git-credential-outlook
- git-credential-yahoo
- git-msgraph
