From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mboxshell: 1.4.1 -> 1.5.0
Date: Fri, 27 Nov 2026 05:13:01 +0000
Message-ID: <593632.c7210447413@nixpkgs.nixlore.dev>
In-Reply-To: <593632@nixpkgs.nixlore.dev>
References: <593632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593632#issuecomment-7210447413
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127051301.j8POSOybMvGQq56wwWnPjtbojhDNeSqTUqbNm-LYngw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593632`
Commit: [`009eba0791bb4fa873d6a3a3841f74ebabc7d694`](https://github.com/NixOS/nixpkgs/commit/009eba0791bb4fa873d6a3a3841f74ebabc7d694) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/009eba0791bb4fa873d6a3a3841f74ebabc7d694..pull/593632/head))
Merge: [`40506f532a45a4afa55ce60f1e1bf13fc62b6f79`](https://github.com/NixOS/nixpkgs/commit/40506f532a45a4afa55ce60f1e1bf13fc62b6f79)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45943443598/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/12mxlg5dqhs4gmdwcjrgrwjvrn54rnjq-mboxshell-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fppgg6gn8g7wdahqwb38f4hcjql50gl3-mboxshell-1.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1hrf8yhpy4fnyk6ys15wy7w36b0cdkp-mboxshell-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mboxshell

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mboxshell

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mboxshell
