From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secure: 1.0.1 -> 2.0.2
Date: Sat, 31 Oct 2026 07:02:45 +0000
Message-ID: <513601.c6540385420@nixpkgs.nixlore.dev>
In-Reply-To: <513601@nixpkgs.nixlore.dev>
References: <513601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513601#issuecomment-6540385420
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031070245.xqTW8GCj5kQcDTKPGv0NfcKJ8AV5qYmFEhVRMmsVi18@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 513601 --eval local`
Commit: [`371b06a0a820fbe19bc6452570cb21be1d680d05`](https://github.com/NixOS/nixpkgs/commit/371b06a0a820fbe19bc6452570cb21be1d680d05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/371b06a0a820fbe19bc6452570cb21be1d680d05..pull/513601/head))
Merge: [`f9867164fa180eebdfa554aab47f8976df608280`](https://github.com/NixOS/nixpkgs/commit/f9867164fa180eebdfa554aab47f8976df608280)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41177580097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jc16kag8f3fcnbgfvgiray8h69m5mfxh-python3.14-secure-2.0.1 \
  /nix/store/15dkqi5h11qds89v6fp9bs8ab7dzmqx9-python3.14-secure-2.0.1-dist \
  /nix/store/m4x62slcwipvfnkqz864ibd3w8p7p624-python3.13-secure-2.0.1-dist \
  /nix/store/3kj34jx0s1pmnpy4ddc0b7qrks1gkhr0-python3.13-secure-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4kxgjvzdccqcfy51hsz89zsjxzfq433-python3.13-secure-2.0.1-dist \
  /nix/store/7pss3imspf8yr5g2i6lzklz3m1nai8h7-python3.14-secure-2.0.1-dist \
  /nix/store/iwwz9nw3spd2ympd7kcj816rmfbjzkzf-python3.14-secure-2.0.1 \
  /nix/store/p44wy3migrc2p53ik300fy3gp1pkzx2y-python3.13-secure-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vgx0m6wjyzkpgr3kmwa4f8kf95bimfhq-python3.13-secure-2.0.1-dist \
  /nix/store/npxja9nhf0h6a2wzx6jmljppszmik85m-python3.14-secure-2.0.1-dist \
  /nix/store/4gh3jnm21lzbw8a03hdswslknw8mz9gz-python3.14-secure-2.0.1 \
  /nix/store/p6387zchzv0zmxbcmgr7nl3qvhww3pfy-python3.13-secure-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.secure
- python314Packages.secure

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.secure
- python313Packages.secure

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.secure
- python314Packages.secure
