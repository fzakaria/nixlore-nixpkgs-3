From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] allegro5: fix build with clang 23, fix useSDL option
Date: Sat, 26 Dec 2026 11:31:15 +0000
Message-ID: <607602.c8091898715@nixpkgs.nixlore.dev>
In-Reply-To: <607602@nixpkgs.nixlore.dev>
References: <607602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607602#issuecomment-8091898715
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607602`
Commit: `14f2bcad23d42c3f2b2e39f81e470d2c17a39332`

---
### `x86_64-linux`

  ✅ 8 packages built:

- allegro5
- animatch
- sbclPackages.cl-liballegro
- sbclPackages.cl-liballegro-nuklear
- liberation-circuit
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- opensurge
- dfhack (dwarf-fortress-packages.dwarf-fortress-full, dwarf-fortress-full)

---
### `aarch64-linux`

  ✅ 6 packages built:

- allegro5
- opensurge
- animatch
- sbclPackages.cl-liballegro
- sbclPackages.cl-liballegro-nuklear
- liberation-circuit

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- sbclPackages.cl-liballegro-nuklear

  ✅ 4 packages built:

- allegro5
- animatch
- opensurge
- sbclPackages.cl-liballegro
