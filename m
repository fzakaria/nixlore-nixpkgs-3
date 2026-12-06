From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-gitlab: 8.5.0 -> 9.1.0
Date: Sun, 06 Dec 2026 20:56:49 +0000
Message-ID: <548273.c7464794834@nixpkgs.nixlore.dev>
In-Reply-To: <548273@nixpkgs.nixlore.dev>
References: <548273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548273#issuecomment-7464794834
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206205649.bdelTGq6U8ptifjnpuHAYXjQ6yuJfQgpJ8gjp8vF2no@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 548273`
Commit: [`9bcc5a11f82ae2b66183a1d12065e0b93f19ec3c`](https://github.com/NixOS/nixpkgs/commit/9bcc5a11f82ae2b66183a1d12065e0b93f19ec3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bcc5a11f82ae2b66183a1d12065e0b93f19ec3c..pull/548273/head))
Merge: [`a493ce855f60db55ed1461d401fc2e085f75784a`](https://github.com/NixOS/nixpkgs/commit/a493ce855f60db55ed1461d401fc2e085f75784a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47694212695/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8km512cs108fwbwnz9iziljg3fq1ddz-python3.13-python-gitlab-9.0.1 \
  /nix/store/g4824jhwa9gkp0mbhgb73svqr47yxwr8-python3.14-python-gitlab-9.0.1 \
  /nix/store/v95n78cddxddfd8mgl630888lgjjyggp-python3.13-datalad-1.8.0 \
  /nix/store/2q4w2sz1yapbb7adj97wh09s9y9rk88q-gitlab-art-0.5.0-dist \
  /nix/store/6rf7h0014djcz702xbj4np8lc2kddc8h-python3.14-datalad-1.8.0 \
  /nix/store/pjs2gw72sdv5dxwjyxv5bspfy578gg7g-gitlabform-6.3.5 \
  /nix/store/9f4wppsx4qrkq63zdvzn6ck71p9s44dc-marge-bot-1.3.1-dist \
  /nix/store/3qv8r3pmcdqgfvqm4pqrlh5xw74jd6zz-gitlab-art-0.5.0 \
  /nix/store/01wjnir9cqixvcqp8rw6iv72mk9c54ab-python3.13-python-gitlab-9.0.1-dist \
  /nix/store/5xgfifv3ccxvxnazq1rw8imiblw1gnc7-packj-0.15-beta-dist \
  /nix/store/jdzjgsz5f7pficlqra272288d1jfdhdc-python3.14-python-gitlab-9.0.1-dist \
  /nix/store/5vs7p4d4s8rg6yhkwqhmky5bpvq19yfl-gitlabform-6.3.5-dist \
  /nix/store/qakfdwhi5qfcgxcfpxswfci4af18qj6n-python3.13-datalad-1.8.0-dist \
  /nix/store/k5s6bamdx6l6z7qrfciywrnchw1f6mbl-packj-0.15-beta \
  /nix/store/j9iikbppvskykrlisfvrakw1s56ngaqk-python3.14-datalad-1.8.0-dist \
  /nix/store/yknkksglgd5nqbxw0664qk5mqzi1zg30-python3.13-heudiconv-1.5.1-dist \
  /nix/store/dam0nfkbzx6rnqghna0ihbxni3lsdk9v-marge-bot-1.3.1 \
  /nix/store/ycqwa21i8mdrzsscjq0kf0wlx8ji9hjd-python3.13-heudiconv-1.5.1
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- datalad-gooey
- python313Packages.datalad-core
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad
- python314Packages.datalad-core
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.heudiconv

  :white_check_mark: 9 packages built:

- datalad
- gitlab-art
- gitlabform
- marge-bot
- packj
- python313Packages.datalad
- python313Packages.heudiconv
- python313Packages.python-gitlab
- python314Packages.python-gitlab
