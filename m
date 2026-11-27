From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-vpn-daemon: 0.14.1 -> 0.14.4
Date: Fri, 27 Nov 2026 03:50:05 +0000
Message-ID: <593860.c7209308292@nixpkgs.nixlore.dev>
In-Reply-To: <593860@nixpkgs.nixlore.dev>
References: <593860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593860#issuecomment-7209308292
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127035005.bz2IxC6XFi_0otqoIecDCPoHUYMgPjUC5zdg9uz6v6Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593860`
Commit: [`904ffe9d654ef7c2e0f4f5acd733fff67a322bbe`](https://github.com/NixOS/nixpkgs/commit/904ffe9d654ef7c2e0f4f5acd733fff67a322bbe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/904ffe9d654ef7c2e0f4f5acd733fff67a322bbe..pull/593860/head))
Merge: [`e72fbba4f0e1e809958fb204510ebff687d6c745`](https://github.com/NixOS/nixpkgs/commit/e72fbba4f0e1e809958fb204510ebff687d6c745)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936222669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85720nmqvfikv3rxcsnn80ln5iff6ncg-proton-vpn-cli-1.1.0-dist \
  /nix/store/kmjpf5afwa7p2b14q4bqpp9zvyhfb15b-python3.14-proton-vpn-daemon-0.14.2-dist \
  /nix/store/lja7nap9g6h1jpx85wdr69jf00m8k374-proton-vpn-cli-1.1.0 \
  /nix/store/m15kdqv3s016svnv2xy0ikgd7ij7iznh-python3.14-proton-vpn-daemon-0.14.2 \
  /nix/store/7gnk5iz5b3vqhpdx1y8hk8cxsjq088gn-python3.13-proton-vpn-daemon-0.14.2-dist \
  /nix/store/vfy63gnhsc0lnvnyzl1knzs0lrqk31z9-python3.13-proton-vpn-daemon-0.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0a627377jkx90rbpralzcghj0pn1dfsh-python3.14-proton-vpn-daemon-0.14.2 \
  /nix/store/dscf0sx3wfz9pfn6xy02w3qgk49gsnqa-proton-vpn-cli-1.1.0 \
  /nix/store/hq89bcg1ziq185sb9l20b3iyvr44qkdh-python3.13-proton-vpn-daemon-0.14.2 \
  /nix/store/ri6ialwyyh610nhb252nvzhyqc7xpn7c-proton-vpn-cli-1.1.0-dist \
  /nix/store/2j5bx9xi1xl1769hpjnqdsgynl6z4nqx-python3.13-proton-vpn-daemon-0.14.2-dist \
  /nix/store/cyjjmkk51ir5fyx1bszjxl3mw65ji44f-python3.14-proton-vpn-daemon-0.14.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.proton-vpn-daemon
- proton-vpn-cli
- python313Packages.proton-vpn-daemon

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.proton-vpn-daemon
- proton-vpn-cli
- python313Packages.proton-vpn-daemon
