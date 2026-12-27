From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: fix linking with libsimulate.a
Date: Sun, 27 Dec 2026 12:17:00 +0000
Message-ID: <608006.c8120101601@nixpkgs.nixlore.dev>
In-Reply-To: <608006@nixpkgs.nixlore.dev>
References: <608006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608006#issuecomment-8120101601
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608006`
Commit: `7168533ed8604a3f043e47edfa973a388061b50b`

---
### `x86_64-linux`

  ❌ 13 packages failed to build:

- minari (python314Packages.minari)
- python314Packages.lerobot
- python314Packages.ale-py
- python314Packages.pettingzoo
- python314Packages.gymnasium
- python314Packages.stable-baselines3
- python314Packages.shimmy
- python314Packages.evosax
- python314Packages.vmas
- python314Packages.brax
- python314Packages.tianshou
- python314Packages.skrl
- python314Packages.torchrl

  ✅ 9 packages built:

- mujoco
- python314Packages.mujoco-core
- python315Packages.mujoco-core
- python314Packages.mujoco
- python315Packages.mujoco
- python314Packages.dm-control
- python314Packages.mjviser
- python314Packages.mujoco-warp
- python314Packages.mujoco-mjx
