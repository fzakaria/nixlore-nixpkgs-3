From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 12.20.1 -> 11.119.3
Date: Mon, 02 Nov 2026 09:53:18 +0000
Message-ID: <576119.c6574143842@nixpkgs.nixlore.dev>
In-Reply-To: <576119@nixpkgs.nixlore.dev>
References: <576119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576119#issuecomment-6574143842
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102095318.p5IhNQCcyozRlg78_RryWBYwZNo2dk_-b6VofO1CKuA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 576119`
Commit: [`db8a00005e56a32fa3740de19aece803385c8018`](https://github.com/NixOS/nixpkgs/commit/db8a00005e56a32fa3740de19aece803385c8018) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db8a00005e56a32fa3740de19aece803385c8018..pull/576119/head))
Merge: [`d77f28dbc54c7da608f3014bebf7f9cbddbd757b`](https://github.com/NixOS/nixpkgs/commit/d77f28dbc54c7da608f3014bebf7f9cbddbd757b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41423168591/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4lx711s79v1v71618dagd28vyj828c6-postman-11.117.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1j1wp386839zghs8h7fkfdq87bw29yi-postman-11.117.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8b7zfayq7jq4ilb9ly9bx08fg4khrzpn-postman-11.117.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- postman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- postman

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- postman
