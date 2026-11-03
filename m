From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-fibers: 1.4.3 -> 2.0.2
Date: Tue, 03 Nov 2026 08:57:49 +0000
Message-ID: <581609.c6599431102@nixpkgs.nixlore.dev>
In-Reply-To: <581609@nixpkgs.nixlore.dev>
References: <581609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581609#issuecomment-6599431102
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103085749._EXyIkQO4-Tokt_wHB00F6PLnNesdgr_sGlBmlRiFU8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581609`
Commit: [`7218902318c114c1cac5ec36345dc02853729d88`](https://github.com/NixOS/nixpkgs/commit/7218902318c114c1cac5ec36345dc02853729d88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7218902318c114c1cac5ec36345dc02853729d88..pull/581609/head))
Merge: [`54af724daf4d69d36e61e8ea3f0d092d02e89ed6`](https://github.com/NixOS/nixpkgs/commit/54af724daf4d69d36e61e8ea3f0d092d02e89ed6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41605356750/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgd0dcmh3908w1w0alvz985a9gq4h3i9-guile-fibers-2.0.0 \
  /nix/store/nbkiwfnxxg10k00azb6m98mwcdfv96ah-gnu-shepherd-1.0.9 \
  /nix/store/w5j8zbgai4k217ski5n97adbcxssira0-guile-goblins-0.18.0 \
  /nix/store/31xifsnvx5jc4vir7z8ppan74zk06lbs-guile-hoot-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkcbqallc6r4ip0p486nrg2657hb287b-guile-fibers-2.0.0 \
  /nix/store/svwqhn3x5fwhxkb3bwkj4aafs7300m9j-guile-goblins-0.18.0 \
  /nix/store/3jlraca2i3w596afxa70chkanyrim80b-gnu-shepherd-1.0.9 \
  /nix/store/fxhmn3p9l2axv83imiksxryyfgmj0p2f-guile-hoot-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mr4xg4kxyxh61n7k4mbm46i5sa6371jr-gnu-shepherd-1.0.9 \
  /nix/store/bglmza248dm7v4ax1bal0h4m92asr6pm-guile-hoot-0.9.0 \
  /nix/store/yvjfyp9mzw7lvdznxzbrq3hw76g280bq-guile-fibers-2.0.0 \
  /nix/store/cri9vkwh38553ff2157hhiawsqlkjwcy-guile-goblins-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gnu-shepherd
- guile-fibers
- guile-goblins
- guile-hoot

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- gnu-shepherd
- guile-fibers
- guile-hoot
- guile-goblins

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- gnu-shepherd
- guile-fibers
- guile-goblins
- guile-hoot
