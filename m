From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Thu, 29 Oct 2026 09:03:51 +0000
Message-ID: <576743.c6492474896@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-6492474896
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029090351.Ur359IBd3V3TpQxQY3LzCIKNa3PajV3du6bdbR4j8lE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 576743`
Commit: [`7cf720799d0f811a30686efa002ad40834147c8c`](https://github.com/NixOS/nixpkgs/commit/7cf720799d0f811a30686efa002ad40834147c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7cf720799d0f811a30686efa002ad40834147c8c..pull/576743/head))
Merge: [`e66afe9b7ad5fdf7488f288aca30c13182a42de9`](https://github.com/NixOS/nixpkgs/commit/e66afe9b7ad5fdf7488f288aca30c13182a42de9)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/40843564442/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/634h4dkyqm2jn2dx4ar759h2pyl0b78r-mitos-unwrapped-0.1.2 \
  /nix/store/n88f48bwjaifbdpvs22wq9d6scblma4m-mitos-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/84kpd0rsx2gpqsxycbvvb1ys8pzb3ss4-mitos-unwrapped-0.1.2 \
  /nix/store/q9w04h1hksdljwgbdfya4rl8zsh5qz5x-mitos-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hjwr32a6jk42rmfdm85gxj6d1m0giqg7-mitos-unwrapped-0.1.2 \
  /nix/store/x155wcszb11c7gjdj79n1ik312d5a8yn-mitos-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mitos-unwrapped
- mitos

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mitos-unwrapped
- mitos

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- mitos
- mitos-unwrapped
