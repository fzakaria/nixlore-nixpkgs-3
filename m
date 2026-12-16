From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove my PGP/GPG fingerprint
Date: Wed, 16 Dec 2026 07:36:48 +0000
Message-ID: <603094.patch.a854e86164c5@nixpkgs.nixlore.dev>
In-Reply-To: <603094@nixpkgs.nixlore.dev>
References: <603094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603094/commits/a854e86164c5c822db175e14d0b465b3f9ccef32
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This key will no longer be used.
I also have no plans to use a PGP/GPG key for now.
---
 maintainers/maintainer-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 476f84abf522..e12c0eea6b3c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15124,7 +15124,6 @@
     github = "kachick";
     githubId = 1180335;
     name = "Kenichi Kamiya";
-    keys = [ { fingerprint = "9121 5D87 20CA B405 C63F  24D2 EF6E 574D 040A E2A5"; } ];
   };
   kacper-uminski = {
     name = "Kacper Uminski";
