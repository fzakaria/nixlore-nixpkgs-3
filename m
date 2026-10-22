From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-ozone: 3.50a -> 3.52b
Date: Thu, 22 Oct 2026 01:53:43 +0000
Message-ID: <566686.c6330782757@nixpkgs.nixlore.dev>
In-Reply-To: <566686@nixpkgs.nixlore.dev>
References: <566686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566686#issuecomment-6330782757
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022015343.YITpAXcufxtKnPPFQomi7w_YSuDKypycBCUw7f8YEtE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566686`
Commit: [`0072bbed86a2d5d5950867476cfda31a20cc56a6`](https://github.com/NixOS/nixpkgs/commit/0072bbed86a2d5d5950867476cfda31a20cc56a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0072bbed86a2d5d5950867476cfda31a20cc56a6..pull/566686/head))
Merge: [`8768ec55e48678ca65baa7ed49eaa2a6f9700d39`](https://github.com/NixOS/nixpkgs/commit/8768ec55e48678ca65baa7ed49eaa2a6f9700d39)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39707923671/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvfnm4fd74krxqwg8rsywwqdkg9bmn5a-segger-ozone-3.50b
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- segger-ozone

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
