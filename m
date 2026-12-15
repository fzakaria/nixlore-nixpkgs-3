From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Tue, 15 Dec 2026 16:26:22 +0000
Message-ID: <600612.c7741919247@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612#issuecomment-7741919247
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 600612`
Commit: [`db8b100cb054f742c707a2398d3e47e5b775e043`](https://github.com/NixOS/nixpkgs/commit/db8b100cb054f742c707a2398d3e47e5b775e043) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db8b100cb054f742c707a2398d3e47e5b775e043..pull/600612/head))
Merge: [`020f3a6483f38b6cd1fda785b51a4f5dfcaa84a4`](https://github.com/NixOS/nixpkgs/commit/020f3a6483f38b6cd1fda785b51a4f5dfcaa84a4)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/49588624321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/mq4fx0syxxcc25a5vywh49sr64gigazd-intel-lpmd-0.1.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- intel-lpmd
