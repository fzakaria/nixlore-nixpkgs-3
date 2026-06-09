From: "Liam White" <whiteln@ornl.gov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add nmwsharp
Date: Tue, 09 Jun 2026 12:58:51 +0000
Message-ID: <529925.patch.e2387515003a@nixpkgs.nixlore.dev>
In-Reply-To: <529925@nixpkgs.nixlore.dev>
References: <529925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529925/commits/e2387515003aa2b5be613210054b68a3c270689b
X-GitHub-Login: liamnwhite1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 297f91537716..a60421d63487 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22052,6 +22052,12 @@
     githubId = 1767648;
     name = "Nikolas Moya";
   };
+  nmwsharp = {
+    email = "nmwsharp@gmail.com";
+    github = "nmwsharp";
+    githubId = 12726725;
+    name = "Nicholas Sharp";
+  }
   no-mood = {
     email = "mood.dev@pm.me";
     github = "no-mood";
