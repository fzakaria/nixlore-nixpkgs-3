From: "Juris Krumgolds" <juris@wivvies.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add yogsagot
Date: Wed, 23 Dec 2026 13:59:48 +0000
Message-ID: <606417.patch.76bd2754d1e3@nixpkgs.nixlore.dev>
In-Reply-To: <606417@nixpkgs.nixlore.dev>
References: <606417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606417/commits/76bd2754d1e3d4fca1f41bd3c6a33664e2f22ee9
X-GitHub-Login: yogsagot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e834aa7d9f8e..fca82690cd76 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -33399,6 +33399,12 @@
       { fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C"; }
     ];
   };
+  yogsagot = {
+    email = "juris.krumgolds@gmail.com"
+    name = "Juris Krumgolds";
+    github = "yogsagot";
+    githubId = 26046163;
+  };
   yoquec = {
     email = "alvaro.viejo@yoquec.com";
     github = "yoquec";
