From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: 14.1 -> 16.0
Date: Sun, 29 Nov 2026 05:49:44 +0000
Message-ID: <594818.c7251483663@nixpkgs.nixlore.dev>
In-Reply-To: <594818@nixpkgs.nixlore.dev>
References: <594818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594818#issuecomment-7251483663
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129054944.C9Zqm3OtLmRLxvl_6SG98w5ZzQio6m_z8B9JUW4zYWw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594818`
Commit: [`06fcbf17ec4d70cecee071b60a9d18e8afee466e`](https://github.com/NixOS/nixpkgs/commit/06fcbf17ec4d70cecee071b60a9d18e8afee466e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06fcbf17ec4d70cecee071b60a9d18e8afee466e..pull/594818/head))
Merge: [`1a882e6191804e463ade91d31b78bd5223ca6a39`](https://github.com/NixOS/nixpkgs/commit/1a882e6191804e463ade91d31b78bd5223ca6a39)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230658713/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bi3336l1gcd6w1fl2rq2x9p5mj14v1nk-lunacy-15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvs33p93hprsxdaz2w542h06wvzxay32-lunacy-15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lunacy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lunacy
