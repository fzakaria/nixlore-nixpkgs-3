From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Fri, 09 Oct 2026 00:03:29 +0000
Message-ID: <567590.c6071470635@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#issuecomment-6071470635
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009000329.Izx7EwoShvwVL2xDaa1h87o70DDxlzzrdM8wfTyCRCk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 567590`
Commit: [`b83bff25de76cf5c272b15ffee56ac5e1b9bc5d1`](https://github.com/NixOS/nixpkgs/commit/b83bff25de76cf5c272b15ffee56ac5e1b9bc5d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b83bff25de76cf5c272b15ffee56ac5e1b9bc5d1..pull/567590/head))
Merge: [`9ce5190c6ac2d9164f68af19c96cdb54e0215ce2`](https://github.com/NixOS/nixpkgs/commit/9ce5190c6ac2d9164f68af19c96cdb54e0215ce2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/37861141249/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/s1iwxrmzm5a86csp2x8lniqh3ixnr8ix-python3.14-pypac-0.19.0 \
  /nix/store/xx026i1x6fh9pc2bh4f4b1735v3wr2l3-python3.13-dukpy-0.6.0 \
  /nix/store/25h8dncnkrq1ci65s5ysy24n7y2v031d-python3.13-markdown-to-confluence-0.6.4-dist \
  /nix/store/2dcn8k5gs50k4i32j9dzkxd5g3imhcwy-python3.14-dukpy-0.6.0-dist \
  /nix/store/19kipgghnvg4l212kknrbpyr3gl6d7yk-python3.14-dukpy-0.6.0-dist \
  /nix/store/gip3pjz8h7mhhn80gxcf05xz8s66p7ci-python3.14-pypac-0.19.0-dist \
  /nix/store/w4d51qmjci6f53s4n2ra9hi8887a09q7-python3.14-dukpy-0.6.0 \
  /nix/store/r5kimppi1d3a8hzdbw94pi3yb1fjsskd-python3.13-markdown-to-confluence-0.6.4 \
  /nix/store/4wyvmihdcsy02awlhv0qkbzki76rzj6l-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/i4497kg8980pd391aa32cnj0na24g14z-mcp-atlassian-0.23.1 \
  /nix/store/idjd80qjm9wpr3nqdwp30sa2yjk94l01-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/bkm3n83wwwcfv0wjr7x6wszmrg1xp45a-python3.13-dukpy-0.6.0-dist \
  /nix/store/wh00csh2dq7fkpsphjyg6azi4b5vhl3d-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/cr8hnk2dj0ylnjmw9n2ilfnqn9bizpcm-python3.13-pypac-0.19.0-dist \
  /nix/store/irbswfbz30xs77mkz5yavrm93hfmsr33-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/gxbafd3ksifp9xj60mnhx9qisrkppgky-python3.13-pypac-0.19.0 \
  /nix/store/j1lf6bgfbfda42ykfbpw23yjpigi8y3p-python3.14-dukpy-0.6.0 \
  /nix/store/8iv6g37ghlcrylva2qa30gb259glqy6b-mcp-atlassian-0.23.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7xmvc5m1k8d4clbag6f14bbrzdwii3qc-python3.14-dukpy-0.6.0 \
  /nix/store/nscqhrrkbjlidl13ldamp657myl75hd1-python3.14-dukpy-0.6.0-dist \
  /nix/store/0if5hxlz4sah07mpl89x5c8yzy80vi62-python3.14-pypac-0.19.0-dist \
  /nix/store/9d03b13aln3461vx76mkxmdxjl85n3zd-python3.13-markdown-to-confluence-0.6.4-dist \
  /nix/store/nvy0qlc306p6ai0a7ammxarcbfilbfyj-python3.14-dukpy-0.6.0 \
  /nix/store/mjkf9gq8bm4wniscaj5gm1zdi8f6cv3h-python3.13-dukpy-0.6.0 \
  /nix/store/1m2q6gcwvl8gr7gki16dy465ky971kby-python3.13-pypac-0.19.0-dist \
  /nix/store/jjf5ipqhp2ka0ilm0bq28p8dvxgd851l-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/1g5kyhsafr9l3v3nf62mswxkzps7a36b-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/l2lgpq24fn834xaklfzhnyfzqxpj521y-python3.13-dukpy-0.6.0-dist \
  /nix/store/979mqxrrkiirjf8qy3k18bmin4z8hcm6-mcp-atlassian-0.23.1 \
  /nix/store/ljzd98356lrbrlhzrzy22cr4jqk9yrfl-mcp-atlassian-0.23.1-dist \
  /nix/store/0pjzvwnjshm5g2zqnf8sbyyq507ldxkg-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/ys5lxx3sh8zzywi9wm24w5jsshvd4jpp-python3.14-pypac-0.19.0 \
  /nix/store/qmzhy30wdmhrixsmvj1m72kiwgxzbm27-python3.13-pypac-0.19.0 \
  /nix/store/60ycgpi1r6bgzdajdyz3c5pyn8pscql2-python3.14-dukpy-0.6.0-dist \
  /nix/store/labsjklvp44y06wxvmph90v3331wv320-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/fd98z45vbalqrpd2ya22rixg1q4mpsfk-python3.13-markdown-to-confluence-0.6.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6chd6ildfnqmbph46q47az7cgj75rgd1-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/p311x0lygnk928ar5vhwx4v0v681d3zz-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/c45jhbxcs0h2wvbhky5gb9frr4dbsa3n-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/c2kzp9314svc8fcz9d1l2ybsgf9yjbrd-python3.14-dukpy-0.6.0 \
  /nix/store/ixfza46ijggw8403h1g7kmafj8fwmx5q-python3.14-dukpy-0.6.0 \
  /nix/store/nyhn1gnz1xdnlh875smyd839gx3b9xfd-python3.13-markdown-to-confluence-0.6.4-dist \
  /nix/store/l2bfs72zg3xj6rrmc5kbymfx4dlprx94-python3.13-dukpy-0.6.0-dist \
  /nix/store/ys2zdn26xy29m2q08vh7c30s1f429l0f-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/zwl88fcs7vlf7apaspf2k0i7lfk2a1wx-python3.14-dukpy-0.6.0-dist \
  /nix/store/4vl3ml6fsbkfrwnqqsj7b99whx6qzha4-python3.13-dukpy-0.6.0 \
  /nix/store/vzhh36y54yny2q77xikvd69vzq78bbkh-python3.14-dukpy-0.6.0-dist \
  /nix/store/lwg2vh21qcgkkw8b2j42p67x3igmm0a0-python3.13-markdown-to-confluence-0.6.4
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- dukpy
- python313Packages.dukpy
- markdown-to-confluence
- python313Packages.markdown-to-confluence
- python314Packages.dukpy
- python313Packages.pypac
- python314Packages.pypac
- python314Packages.markdown-to-confluence
- mcp-atlassian

---
### `aarch64-linux`
:white_check_mark: 9 packages built:

- dukpy
- python313Packages.dukpy
- markdown-to-confluence
- python313Packages.markdown-to-confluence
- python314Packages.dukpy
- python314Packages.markdown-to-confluence
- python314Packages.pypac
- python313Packages.pypac
- mcp-atlassian

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- mcp-atlassian
- python313Packages.pyobjc-framework-SystemConfiguration
- python313Packages.pypac
- python314Packages.pyobjc-framework-SystemConfiguration
- python314Packages.pypac
:white_check_mark: 6 packages built:

- dukpy
- markdown-to-confluence
- python313Packages.dukpy
- python313Packages.markdown-to-confluence
- python314Packages.dukpy
- python314Packages.markdown-to-confluence
