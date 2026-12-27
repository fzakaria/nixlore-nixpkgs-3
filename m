From: "Marco De Luca" <marcodl404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mdnix
Date: Sun, 27 Dec 2026 22:56:20 +0000
Message-ID: <608256.patch.02ce58657299@nixpkgs.nixlore.dev>
In-Reply-To: <608256@nixpkgs.nixlore.dev>
References: <608256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608256/commits/02ce58657299a56ab4964a05c66793fcd24076ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e69aad43eec719abd96b99f72a9b9f48e350ab76)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ce02a76590..c90aee10ae83 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19084,6 +19084,12 @@
     name = "Matt Layher";
     keys = [ { fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; } ];
   };
+  mdnix = {
+    email = "marcodl404@gmail.com";
+    github = "mdnix";
+    githubId = 43579204;
+    name = "Marco De Luca";
+  };
   mdorman = {
     email = "mdorman@jaunder.io";
     github = "mdorman";
