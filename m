From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.21.0 -> 2.22.0
Date: Sun, 20 Dec 2026 14:44:33 +0000
Message-ID: <604728.c7888693619@nixpkgs.nixlore.dev>
In-Reply-To: <604728@nixpkgs.nixlore.dev>
References: <604728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604728#issuecomment-7888693619
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604728 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.transformer-engine --package python313Packages.transformer-engine.tests --package python314Packages.transformer-engine.tests --package python314Packages.transformer-engine`
Commit: `8e3af1339747d63050af5807fd74fcb19ac442b3`

---
### `x86_64-linux`

  ✅ 8 tests built:

- python314Packages.transformer-engine.tests.withNvshmem
- python313Packages.transformer-engine.tests.withOutNcclEp
- python314Packages.transformer-engine.tests.withCusolvermp
- python313Packages.transformer-engine.tests.withMpi
- python313Packages.transformer-engine.tests.withCusolvermp
- python313Packages.transformer-engine.tests.withNvshmem
- python314Packages.transformer-engine.tests.withMpi
- python314Packages.transformer-engine.tests.withOutNcclEp

  ✅ 2 packages built:

- python313Packages.transformer-engine
- python314Packages.transformer-engine
