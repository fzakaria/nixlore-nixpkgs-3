From: "Wesley Nelson" <wgn@wesnel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: update wesnel
Date: Fri, 17 Apr 2020 03:27:25 +0000
Message-ID: <85419.patch.e8aed4a84d49@nixpkgs.nixlore.dev>
In-Reply-To: <85419@nixpkgs.nixlore.dev>
References: <85419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85419/commits/e8aed4a84d4937481cb1e674dad5b7dc270e6b4a
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5ce26b0a3d62..eda3b712833a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8133,9 +8133,13 @@
   };
   wesnel = {
     name = "Wesley Nelson";
-    email = "wesley@sent.as";
+    email = "wgn@wesnel.dev";
     github = "wesnel";
     githubId = 43357387;
+    keys = [{
+      longkeyid = "rsa4096/0xA776D2AD099E8BC0";
+      fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0";
+    }];
   };
   WhittlesJr = {
     email = "alex.joseph.whitt@gmail.com";
