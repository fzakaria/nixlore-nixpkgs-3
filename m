From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: use meta.{pkg,cmake}ConfigModules, fix new cmake-config test
Date: Fri, 25 Dec 2026 17:37:12 +0000
Message-ID: <607222.c8072460380@nixpkgs.nixlore.dev>
In-Reply-To: <607222@nixpkgs.nixlore.dev>
References: <607222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607222#issuecomment-8072460380
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607222 --tests`
Commit: `5622615e288333c64b788ed2dffc457057fee1be`

---
### `x86_64-linux`

  ✅ 8 tests built:

- groonga.tests.cmake-config
- groonga.tests.pgroonga (postgresql18Packages.pgroonga, postgresqlPackages.pgroonga)
- groonga.tests.pkg-config
- groonga.tests.pgroonga.tests.regression (postgresql18Packages.pgroonga.tests.regression, postgresqlPackages.pgroonga.tests.regression)
- postgresql16Packages.pgroonga.tests.regression
- postgresql17Packages.pgroonga.tests.regression
- postgresql19Packages.pgroonga.tests.regression
- postgresql15Packages.pgroonga.tests.regression

  ✅ 5 packages built:

- groonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresql17Packages.pgroonga
- postgresql19Packages.pgroonga
