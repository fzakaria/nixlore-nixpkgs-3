From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oras: 1.3.5 -> 1.5.0
Date: Tue, 03 Nov 2026 09:29:36 +0000
Message-ID: <581535.c6600024049@nixpkgs.nixlore.dev>
In-Reply-To: <581535@nixpkgs.nixlore.dev>
References: <581535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581535#issuecomment-6600024049
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103092936.2WL9h1i7aqx01Ejks14hCFdAe2F_vWr6r_wemWWAieg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581535`
Commit: [`4ab4af3dcfaf84b5bd4e1ab88f58477e2c631bc9`](https://github.com/NixOS/nixpkgs/commit/4ab4af3dcfaf84b5bd4e1ab88f58477e2c631bc9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ab4af3dcfaf84b5bd4e1ab88f58477e2c631bc9..pull/581535/head))
Merge: [`5f69a319572468ca931895cacabda1bb2f3ec45c`](https://github.com/NixOS/nixpkgs/commit/5f69a319572468ca931895cacabda1bb2f3ec45c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41609378116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shr4bb8jx91m6a5gshbm09m51s7m9zwq-copacetic-0.14.2 \
  /nix/store/lvhq3psfsbs6k4kvr6k532q2f04674d6-oras-1.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ihkfw5bl48jkbvlxlhk0zv7s78rgm9q6-oras-1.3.6 \
  /nix/store/dbrir87n40azcm7w9laba0nnarspgmpg-copacetic-0.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f7lzrn5jxhmnbk5d38mpa3xgm5js9lfj-oras-1.3.6 \
  /nix/store/g30mnmckg2av7qlxldg169mgca6wra0i-copacetic-0.14.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- oras
- copacetic

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- oras
- copacetic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- copacetic
- oras
