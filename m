From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: dont leak build host kernel version
Date: Tue, 22 Dec 2026 20:40:42 +0000
Message-ID: <605934.c7966903793@nixpkgs.nixlore.dev>
In-Reply-To: <605934@nixpkgs.nixlore.dev>
References: <605934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605934#issuecomment-7966903793
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605934 --tests`
Commit: `c597f6184a03bc1afc381ca182eba75c9f35cef1`

---
### `x86_64-linux`

  ✅ 6 tests built:

- postgresql17Packages.timescaledb.tests.extension
- postgresql17Packages.timescaledb-apache.tests.extension
- postgresql16Packages.timescaledb.tests.extension
- postgresql16Packages.timescaledb-apache.tests.extension
- postgresqlPackages.timescaledb.tests.extension (postgresql18Packages.timescaledb.tests.extension)
- postgresqlPackages.timescaledb-apache.tests.extension (postgresql18Packages.timescaledb-apache.tests.extension)

  ✅ 6 packages built:

- postgresql16Packages.timescaledb
- postgresql17Packages.timescaledb
- postgresql17Packages.timescaledb-apache
- postgresql16Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)
