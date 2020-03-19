From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Moved addition to maintaines list to dedicated PR.
Date: Thu, 19 Mar 2020 08:12:03 +0000
Message-ID: <82926.patch.c7a81ec3aee2@nixpkgs.nixlore.dev>
In-Reply-To: <82926@nixpkgs.nixlore.dev>
References: <82926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82926/commits/c7a81ec3aee27dbfec4fb3f5b92df4f3d77700a2
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7c239f902fae13cfa0a9a45b0cab703fb5d3d01f.
---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f225cbde15ee..336ee7a88306 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7809,12 +7809,6 @@
     githubId = 3889405;
     name = "vyp";
   };
-  wamserma = {
-    name = "Markus S. Wamser";
-    email = "github-dev@mail2013.wamser.eu";
-    github = "wamserma";
-    githubId = 60148;
-  };
   waynr = {
     name = "Wayne Warren";
     email = "wayne.warren.s@gmail.com";
