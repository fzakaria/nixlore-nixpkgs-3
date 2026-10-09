From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Fri, 09 Oct 2026 00:13:19 +0000
Message-ID: <567590.c6071582814@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#issuecomment-6071582814
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009001319.1E6jpWYCqxCT69dwfYwtg1XrOnFc8_VVCQp9Jdz5sFM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 567590`
Commit: [`b83bff25de76cf5c272b15ffee56ac5e1b9bc5d1`](https://github.com/NixOS/nixpkgs/commit/b83bff25de76cf5c272b15ffee56ac5e1b9bc5d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b83bff25de76cf5c272b15ffee56ac5e1b9bc5d1..pull/567590/head))
Merge: [`9ce5190c6ac2d9164f68af19c96cdb54e0215ce2`](https://github.com/NixOS/nixpkgs/commit/9ce5190c6ac2d9164f68af19c96cdb54e0215ce2)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/37863034990/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pr5hkywc0rzp6inqmfsnwxmlfm969rcc-python3.13-pypac-0.19.0 \
  /nix/store/mws86i243wjybzsr4279kfxx2jmq6kb5-mcp-atlassian-0.23.1 \
  /nix/store/6chd6ildfnqmbph46q47az7cgj75rgd1-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/p311x0lygnk928ar5vhwx4v0v681d3zz-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/c45jhbxcs0h2wvbhky5gb9frr4dbsa3n-python3.14-markdown-to-confluence-0.6.4-dist \
  /nix/store/c2kzp9314svc8fcz9d1l2ybsgf9yjbrd-python3.14-dukpy-0.6.0 \
  /nix/store/s12c2x58sj3q1j2nb46mvq4p8z9nh521-mcp-atlassian-0.23.1-dist \
  /nix/store/ixfza46ijggw8403h1g7kmafj8fwmx5q-python3.14-dukpy-0.6.0 \
  /nix/store/nyhn1gnz1xdnlh875smyd839gx3b9xfd-python3.13-markdown-to-confluence-0.6.4-dist \
  /nix/store/l2bfs72zg3xj6rrmc5kbymfx4dlprx94-python3.13-dukpy-0.6.0-dist \
  /nix/store/a0d5ibka152lp4frpwi0fgls4mbdbsvf-python3.14-pypac-0.19.0-dist \
  /nix/store/la1gfdrchvvj5rczgk10si02niskvfb7-python3.13-pyobjc-framework-SystemConfiguration-11.1 \
  /nix/store/ys2zdn26xy29m2q08vh7c30s1f429l0f-python3.14-markdown-to-confluence-0.6.4 \
  /nix/store/dcnk1rz8fsfs1v2x0pgssxsjvg53gnbq-python3.14-pypac-0.19.0 \
  /nix/store/zwl88fcs7vlf7apaspf2k0i7lfk2a1wx-python3.14-dukpy-0.6.0-dist \
  /nix/store/068vr603kdzg2m6aqzlr7f3p62nwjd2s-python3.13-pyobjc-framework-SystemConfiguration-11.1-dist \
  /nix/store/4vl3ml6fsbkfrwnqqsj7b99whx6qzha4-python3.13-dukpy-0.6.0 \
  /nix/store/1p89m7gcypryfj74h92qyjd2cqkvgl7r-python3.14-pyobjc-framework-SystemConfiguration-11.1-dist \
  /nix/store/vzhh36y54yny2q77xikvd69vzq78bbkh-python3.14-dukpy-0.6.0-dist \
  /nix/store/214jkf0m4k3n2gb4xzsplcwzrc18dihj-python3.13-pypac-0.19.0-dist \
  /nix/store/lwg2vh21qcgkkw8b2j42p67x3igmm0a0-python3.13-markdown-to-confluence-0.6.4 \
  /nix/store/pl28z62vc9js70xh8d5i15p8kdihfjww-python3.14-pyobjc-framework-SystemConfiguration-11.1
```
---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 11 packages built:

- dukpy
- markdown-to-confluence
- mcp-atlassian
- python313Packages.dukpy
- python313Packages.markdown-to-confluence
- python313Packages.pyobjc-framework-SystemConfiguration
- python313Packages.pypac
- python314Packages.dukpy
- python314Packages.markdown-to-confluence
- python314Packages.pyobjc-framework-SystemConfiguration
- python314Packages.pypac
