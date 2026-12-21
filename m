From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] vaultwarden: 1.37.5 -> 1.38.0
Date: Mon, 21 Dec 2026 19:59:28 +0000
Message-ID: <605359.c7924756731@nixpkgs.nixlore.dev>
In-Reply-To: <605359@nixpkgs.nixlore.dev>
References: <605359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605359#issuecomment-7924756731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605359 --additional-package vaultwarden.tests`
Commit: `3fe7e6026e67e3677ae90fcf511875ca177cafa8`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 5 tests built:

- vaultwarden.tests.sqlite-backup
- vaultwarden.tests.postgresql
- vaultwarden.tests.mysql
- vaultwarden.tests.sqlite
- vaultwarden.tests.sqlite_system

  ✅ 4 packages built:

- vaultwarden-postgresql
- vaultwarden-mysql
- vaultwarden (vaultwarden-sqlite)
- vaultwarden-webvault
