From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: migrate to systemd-nspawn
Date: Wed, 30 Dec 2026 21:00:52 +0000
Message-ID: <609217.c8234533761@nixpkgs.nixlore.dev>
In-Reply-To: <609217@nixpkgs.nixlore.dev>
References: <609217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609217#issuecomment-8234533761
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609217 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `a2cded466a76b8090765c98c88ca2381be008644`

---
### `x86_64-linux`

  ✅ 6 tests built:

- forgejo.tests.mysql
- forgejo.tests.postgres
- forgejo-lts.tests.mysql
- forgejo-lts.tests.postgres
- forgejo-lts.tests.sqlite3
- forgejo.tests.sqlite3

---
### `aarch64-linux`

  ✅ 6 tests built:

- forgejo.tests.mysql
- forgejo.tests.postgres
- forgejo-lts.tests.mysql
- forgejo-lts.tests.sqlite3
- forgejo-lts.tests.postgres
- forgejo.tests.sqlite3
