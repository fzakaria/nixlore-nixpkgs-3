From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqwest: 0.14.0 -> 0.16.0
Date: Tue, 20 Oct 2026 22:03:09 +0000
Message-ID: <572042.c6302746439@nixpkgs.nixlore.dev>
In-Reply-To: <572042@nixpkgs.nixlore.dev>
References: <572042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572042#issuecomment-6302746439
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020220309.GDTfBYOuddS6mX-vfdWtCVU-aJ0ks6rDrJuOWDCOzLI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572042`
Commit: [`2fe6f85bb634401494a7d29536238f080d6073f3`](https://github.com/NixOS/nixpkgs/commit/2fe6f85bb634401494a7d29536238f080d6073f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fe6f85bb634401494a7d29536238f080d6073f3..pull/572042/head))
Merge: [`d7b73674ee0e1dfc69b228c2a2ac0e09ac2ec6e3`](https://github.com/NixOS/nixpkgs/commit/d7b73674ee0e1dfc69b228c2a2ac0e09ac2ec6e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39502061265/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcdrkjjq9y82q4mdmhygc0d1hwz2hjn3-python3.14-pyqwest-0.12.0-dist \
  /nix/store/jqhw6mv6p7h8pc5881kyr4wcngpbj0gs-python3.13-pyqwest-0.12.0-dist \
  /nix/store/83z8y1qm0721hrsqzcl2813sdfjhrzwn-python3.13-pyqwest-0.12.0 \
  /nix/store/49vm0lbh8ljkikr2qdhgirk4d0sh7lhn-python3.14-pyqwest-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8z0jz0vdgpb24y067n8grz0fia96513i-python3.14-pyqwest-0.12.0-dist \
  /nix/store/08h2gr4ba2hjglvmncx2q0bxm1ff0gx6-python3.13-pyqwest-0.12.0 \
  /nix/store/qzmd7ci8hsdzzljjfhjf9b32xhswvf2p-python3.14-pyqwest-0.12.0 \
  /nix/store/snj3f2m10k5qs82bknarakdaqyfrm5ml-python3.13-pyqwest-0.12.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zykavn8kv4bkqz4i916ysca9x7ly1ddj-python3.14-pyqwest-0.12.0-dist \
  /nix/store/vd2p3bv5k1sax1viab1sv5hagy4dv1y9-python3.14-pyqwest-0.12.0 \
  /nix/store/ly3wa3zpf7kraxq3m6ch2v97766jpvs5-python3.13-pyqwest-0.12.0 \
  /nix/store/n28yn06qqlwqhhpn701gx8zqk63k1v02-python3.13-pyqwest-0.12.0-dist
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.connectrpc
- python314Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  :white_check_mark: 2 packages built:

- python313Packages.pyqwest
- python314Packages.pyqwest

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  :white_check_mark: 2 packages built:

- python313Packages.pyqwest
- python314Packages.pyqwest

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python313Packages.connectrpc
- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.connectrpc
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  :white_check_mark: 2 packages built:

- python313Packages.pyqwest
- python314Packages.pyqwest
