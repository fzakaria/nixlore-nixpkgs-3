From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.linear-operator: skip failing test on aarch64-linux
Date: Tue, 29 Dec 2026 10:52:06 +0000
Message-ID: <608870.c8183042932@nixpkgs.nixlore.dev>
In-Reply-To: <608870@nixpkgs.nixlore.dev>
References: <608870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608870#issuecomment-8183042932
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608870`
Commit: `abce0d3991ab771f5b8e67e303ef00e6aab684cd`

---
### `x86_64-linux`

  ✅ 6 packages built:

- python314Packages.linear-operator
- python314Packages.gpytorch
- python314Packages.botorch
- python314Packages.ax-platform
- python314Packages.syne-tune
- python314Packages.optuna-dashboard

---
### `aarch64-linux`

  ✅ 6 packages built:

- python314Packages.linear-operator
- python314Packages.gpytorch
- python314Packages.botorch
- python314Packages.ax-platform
- python314Packages.syne-tune
- python314Packages.optuna-dashboard

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python314Packages.gpytorch

  ✅ 1 package built:

- python314Packages.linear-operator
