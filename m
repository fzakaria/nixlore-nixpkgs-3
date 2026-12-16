From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] shadow: 4.20.4 -> 4.20.5
Date: Wed, 16 Dec 2026 13:29:10 +0000
Message-ID: <603029.c7772348777@nixpkgs.nixlore.dev>
In-Reply-To: <603029@nixpkgs.nixlore.dev>
References: <603029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603029#issuecomment-7772348777
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603029 --checkout commit --tests --package shadow`
Commit: `460b58503c021b10ac2fa3d6965d60ba94f4b609`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- shadow.tests.shadow.login
- shadow.tests.shadow.system

  ✅ 1 package built:

- shadow

---
### `aarch64-linux`

  ✅ 2 tests built:

- shadow.tests.shadow.login
- shadow.tests.shadow.system

  ✅ 1 package built:

- shadow

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- shadow.tests.shadow.login
- shadow.tests.shadow.system
