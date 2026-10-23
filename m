From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.atlassian-python-api: 4.0.7 -> 5.0.10
Date: Fri, 23 Oct 2026 11:11:40 +0000
Message-ID: <553254.c6363559406@nixpkgs.nixlore.dev>
In-Reply-To: <553254@nixpkgs.nixlore.dev>
References: <553254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553254#issuecomment-6363559406
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023111140._kiRj_LSymaEFEHvzMBN1N2yztd6CD_4w8p0vUye6ZU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553254`
Commit: [`5db463a8332b538685f7bf3cd886460849738e2e`](https://github.com/NixOS/nixpkgs/commit/5db463a8332b538685f7bf3cd886460849738e2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5db463a8332b538685f7bf3cd886460849738e2e..pull/553254/head))
Merge: [`148df0c6e3b35f2b9c55871b33cdfc83f84bf9bd`](https://github.com/NixOS/nixpkgs/commit/148df0c6e3b35f2b9c55871b33cdfc83f84bf9bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39940918415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mv2fiw8xwsij1cfq0fbrfr6rwb25f0y-python3.14-atlassian-python-api-5.0.5-dist \
  /nix/store/5yz2m5kzlvywfj12zii07bkmjbv4idqw-python3.14-atlassian-python-api-5.0.5 \
  /nix/store/8zynhwpc97as7ld8w2ir4s4npciknvj3-python3.13-atlassian-python-api-5.0.5-dist \
  /nix/store/7ly0bn0fad3gsd1zi6wi22685g9vp0ls-python3.13-atlassian-python-api-5.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s2nj80igp7nh5crgz4pbzxvqlw78haa0-python3.14-atlassian-python-api-5.0.5 \
  /nix/store/7zimj8bqanr8j26nbw03r0fm95q68m37-python3.13-atlassian-python-api-5.0.5 \
  /nix/store/5ki6nlp9di6prwswv9r6dpqimbk56rba-python3.14-atlassian-python-api-5.0.5-dist \
  /nix/store/9v6gwn9xqcdy47703cy5y71flv56zfkh-python3.13-atlassian-python-api-5.0.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87igzb85gmy06kfbg60zjz202gzchr4q-python3.13-atlassian-python-api-5.0.5 \
  /nix/store/i70pzd80j14g8qzs435s53wv5h2bq47s-python3.13-atlassian-python-api-5.0.5-dist \
  /nix/store/3q3cp1x8d6p48370pfxhcz92rg509xjj-python3.14-atlassian-python-api-5.0.5 \
  /nix/store/cfd1qjqfw3k73rnqvwqv8ga3a1zxmv2z-python3.14-atlassian-python-api-5.0.5-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- conkeyscan

  :white_check_mark: 2 packages built:

- python314Packages.atlassian-python-api
- python313Packages.atlassian-python-api

---
### `aarch64-linux`

  :x: 1 package failed to build:

- conkeyscan

  :white_check_mark: 2 packages built:

- python314Packages.atlassian-python-api
- python313Packages.atlassian-python-api

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- conkeyscan

  :white_check_mark: 2 packages built:

- python313Packages.atlassian-python-api
- python314Packages.atlassian-python-api
