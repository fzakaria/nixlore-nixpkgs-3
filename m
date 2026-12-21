From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: drop unused pkgs.path bind mount in updateScript
Date: Mon, 21 Dec 2026 05:08:10 +0000
Message-ID: <605334.c7902235493@nixpkgs.nixlore.dev>
In-Reply-To: <605334@nixpkgs.nixlore.dev>
References: <605334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605334#issuecomment-7902235493
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221050810.x64nGgfxwG7vx_5z3JbaRKCrtZPdGpxE8-TTgeJ8_dw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605334 --additional-package gradle.tests --additional-package gradle_9.tests --additional-package jspecify.mitmCache.updateScript`
Commit: `3ed1be844a9367cd7e97bc22293f0ac45f63fbf1`

---
### `x86_64-linux`

  ✅ 6 tests built:

- gradle.tests.toolchains
- gradle.tests.version
- gradle.tests.java-application
- gradle_9.tests.version
- gradle_9.tests.toolchains
- gradle_9.tests.java-application

  ✅ 1 package built:

- jspecify.mitmCache.updateScript

---
### `aarch64-linux`

  ✅ 6 tests built:

- gradle.tests.version
- gradle.tests.toolchains
- gradle.tests.java-application
- gradle_9.tests.version
- gradle_9.tests.toolchains
- gradle_9.tests.java-application

  ✅ 1 package built:

- jspecify.mitmCache.updateScript
