From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.insightface: 1.0.1 -> 2.2
Date: Thu, 22 Oct 2026 15:03:18 +0000
Message-ID: <564388.c6343984330@nixpkgs.nixlore.dev>
In-Reply-To: <564388@nixpkgs.nixlore.dev>
References: <564388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564388#issuecomment-6343984330
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022150318.MvEQSx8ZgaaX9DtJ1ZWPQsJ8-6ySDxHu97CPQk985t4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564388`
Commit: [`970bc035340d8b4d2b9b7ffc26b9ad1e3fa60642`](https://github.com/NixOS/nixpkgs/commit/970bc035340d8b4d2b9b7ffc26b9ad1e3fa60642) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/970bc035340d8b4d2b9b7ffc26b9ad1e3fa60642..pull/564388/head))
Merge: [`771f523c370e1cf31f6d3b15ddb47d2b44e3118d`](https://github.com/NixOS/nixpkgs/commit/771f523c370e1cf31f6d3b15ddb47d2b44e3118d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39800523197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hp3wbrgx9hgj9wa96p19kg2ydnv48318-python3.13-insightface-2.1 \
  /nix/store/2r2chs3fdhcc8c1yy0j8flfwqc038bja-python3.13-insightface-2.1-dist \
  /nix/store/21318y38awkdxsgmzyjkblpx8d7w2kqs-python3.14-insightface-2.1 \
  /nix/store/yglyn9mapqnxrb2q1km9ijpwrrjrdc6w-python3.14-insightface-2.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l2f07b8x87bms3bl00m3qk6h2jqqx2f0-python3.13-insightface-2.1 \
  /nix/store/x8xyp5c99cr3np2i3i1rp6bikhmyxjal-python3.14-insightface-2.1 \
  /nix/store/8pyxxl86sfailywysn0idbkqczdcvjgn-python3.14-insightface-2.1-dist \
  /nix/store/79j26plckjsjzhh1rijraczpcb21fycx-python3.13-insightface-2.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.insightface
- python313Packages.insightface

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.insightface
- python313Packages.insightface

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
