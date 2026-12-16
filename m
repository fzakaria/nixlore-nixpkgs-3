From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] shadow: 4.20.4 -> 4.20.5
Date: Wed, 16 Dec 2026 13:58:26 +0000
Message-ID: <603030.c7773164717@nixpkgs.nixlore.dev>
In-Reply-To: <603030@nixpkgs.nixlore.dev>
References: <603030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603030#issuecomment-7773164717
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603030 --checkout commit --tests --package shadow`
Commit: `201489db8bab126105b3a144f1b864fba4672952`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- shadow.tests.shadow.login
- shadow.tests.shadow.system

  ✅ 1 package built:

- shadow

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- shadow.tests.shadow.login
- shadow.tests.shadow.system

  ✅ 1 package built:

- shadow

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- shadow.tests.shadow.login
- shadow.tests.shadow.system
