From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add tomhesse
Date: Fri, 22 May 2026 17:01:47 +0000
Message-ID: <523085.patch.b382af7c9c48@nixpkgs.nixlore.dev>
In-Reply-To: <523085@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085/commits/b382af7c9c48b7cbb4a557e4a1079c74393b3b1a
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8b8b358532f..4fe04db68393 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30674,6 +30674,13 @@
     githubId = 61303;
     name = "Tom Fitzhenry";
   };
+  tomhesse = {
+    name = "Tom Hesse";
+    github = "tomhesse";
+    githubId = 110232960;
+    email = "contact@tomhesse.xyz";
+    keys = [ { fingerprint = "1663 EC2E 7C8C 8E95 BE95  9EB3 ABF7 7DD0 DF58 CFF4"; } ];
+  };
   tomhoule = {
     email = "secondary+nixpkgs@tomhoule.com";
     github = "tomhoule";
