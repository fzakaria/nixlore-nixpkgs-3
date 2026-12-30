From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cvxopt: fix build on darwin
Date: Wed, 30 Dec 2026 08:44:06 +0000
Message-ID: <609197.c8215366008@nixpkgs.nixlore.dev>
In-Reply-To: <609197@nixpkgs.nixlore.dev>
References: <609197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609197#issuecomment-8215366008
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609197`
Commit: `fe3d71452d369654be0bcbc10e6a7369abd652da`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.control
- python315Packages.control

---
### `aarch64-linux`

  ✅ 2 packages built:

- python314Packages.control
- python315Packages.control

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- python314Packages.scikit-survival
- python314Packages.jaxopt
- python314Packages.mim-solvers
- sage
- sageWithDoc

  ✅ 10 packages built:

- python314Packages.cvxopt
- python314Packages.picos
- python315Packages.cvxopt
- python315Packages.control
- python315Packages.picos
- python314Packages.control
- python314Packages.osqp
- python314Packages.cvxpy
- python314Packages.qpsolvers
- python314Packages.pepit
