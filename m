From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jibri: 8.0-235-g87bcd3c -> 8.0-249-g77f6aa1
Date: Tue, 24 Nov 2026 20:42:31 +0000
Message-ID: <592464.c7143949441@nixpkgs.nixlore.dev>
In-Reply-To: <592464@nixpkgs.nixlore.dev>
References: <592464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592464#issuecomment-7143949441
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124204231.ffAGUByzZS-XUOJ562O1aPz_sacj2F75Z4V1LeCkD6U@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592464`
Commit: [`5ebca9cd0e264b981b05a353dace7e9f1f69043a`](https://github.com/NixOS/nixpkgs/commit/5ebca9cd0e264b981b05a353dace7e9f1f69043a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ebca9cd0e264b981b05a353dace7e9f1f69043a..pull/592464/head))
Merge: [`f4ab4a819d80ffaace058cce9db0bafb38362c19`](https://github.com/NixOS/nixpkgs/commit/f4ab4a819d80ffaace058cce9db0bafb38362c19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45483235839/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zpivdw55jmfp1vl0pi0lnb9l40jabxr8-jibri-8.0-245-gc238ad7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0n81m064r1lxnw2zjfmfgfydqdpsw62d-jibri-8.0-245-gc238ad7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jibri

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jibri
