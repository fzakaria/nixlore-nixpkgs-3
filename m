From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildEnv: improvements
Date: Sat, 10 Oct 2015 18:22:18 +0000
Message-ID: <10308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10308
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the possibility to specify arbitrary arguments
(same as with other derivation helpers).

This allows one to use a buildEnv helper to define a
package.

Tests:
-  Using fixed attribute throws an error.
-  Using an arbitrary attribute such as `nativeBuildInputs`,
  `meta`, `dontPatchELF` or `dontStrip` work fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10308
base-commit: d7c0612f4bf8f92cc75a29ed6619221ace049644
