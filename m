From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modsecurity-crs: 3.3.4 -> 4.32.0
Date: Mon, 30 Nov 2026 22:24:26 +0000
Message-ID: <592450.c7293803574@nixpkgs.nixlore.dev>
In-Reply-To: <592450@nixpkgs.nixlore.dev>
References: <592450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592450#issuecomment-7293803574
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130222426.Wu7nkH-DQsmxuWKC80yxoxXjtxj08mKFufU0I4jVl0o@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592450 --tests`
Commit: [`a117a39eff8c32b231769b9360a128fe338a0966`](https://github.com/NixOS/nixpkgs/commit/a117a39eff8c32b231769b9360a128fe338a0966) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a117a39eff8c32b231769b9360a128fe338a0966..pull/592450/head))
Merge: [`8280af2c6ad9f7b0a7982e27727e8ce28e15748d`](https://github.com/NixOS/nixpkgs/commit/8280af2c6ad9f7b0a7982e27727e8ce28e15748d)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46525129116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/263dqmpc41g67yg5zb913fvcdaqghabi-nixpkgs-manual-27.05 \
  /nix/store/cd0w1njfsnkvrk6yk5kgwqr9gipms94k-modsecurity-crs-4.31.0 \
  /nix/store/dg6n5dgqg6z04pvhmrhbw1y5ll34zafs-vm-test-run-nginx-modsecurity-mainline \
  /nix/store/2sf5127wfyi20kyx1knnq5h80yg1nrjj-source-salted-fr3qghhi8id1 \
  /nix/store/945f3ygrv7qsc6dzfrfjn2n2j3qswg6l-libmodsecurity-3.0.17-dev \
  /nix/store/2mcy2zn40k0pnprmkhmi8y083kj8x2b2-libmodsecurity-3.0.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/cpmkmkrmwm8g7ynyhsj0klw35qs99xg0-libmodsecurity-3.0.17 \
  /nix/store/vh6v1sjk353va49hnfvxvlj5gha0gyg3-source-salted-fmskd64cdl39 \
  /nix/store/7hdgin9465d0j4j608lnfy617xv774li-libmodsecurity-3.0.17-dev \
  /nix/store/0ndf9mbc094z87p64qilfh0q12ya0ss8-nixpkgs-manual-27.05 \
  /nix/store/cvk34n1870qq8jyq7z1p9xx4367826qj-modsecurity-crs-4.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/k0iz39hbqrgynbnpal11spdgvx4b4afx-nixpkgs-manual-27.05 \
  /nix/store/2l2fvb5f7f9bs6v4b8ci6zqpkjhf42gb-libmodsecurity-3.0.17-dev \
  /nix/store/5fy92pyds04w6qmn1kynify3bq1r4xk7-modsecurity-crs-4.31.0 \
  /nix/store/3ka84zis4sqh9101vka123njpsm4q9hi-source-salted-7g7w1rg2wnms \
  /nix/store/f4qs040yqapj4h6hyjllb6w87qyyncva-libmodsecurity-3.0.17
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 tests built:

- nixpkgs-manual.tests.manpage-urls
- libmodsecurity.tests.nginx-modsecurity
:white_check_mark: 3 packages built:

- libmodsecurity
- nixpkgs-manual
- modsecurity-crs

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- libmodsecurity
- nixpkgs-manual
- modsecurity-crs
:grey_question: 1 package not supported on this runner:

- libmodsecurity.tests.nginx-modsecurity

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- nixpkgs-manual.tests.manpage-urls
:white_check_mark: 3 packages built:

- libmodsecurity
- modsecurity-crs
- nixpkgs-manual
:grey_question: 1 package not supported on this runner:

- libmodsecurity.tests.nginx-modsecurity
