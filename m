From: "stinmark" <austinemark254@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add stinmark
Date: Sat, 05 Dec 2026 13:45:11 +0000
Message-ID: <597935.patch.3753a3b0318b@nixpkgs.nixlore.dev>
In-Reply-To: <597935@nixpkgs.nixlore.dev>
References: <597935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597935/commits/3753a3b0318ba4642b382b3de1e4fc992a721070
X-GitHub-Login: stinmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..5ad3dec98c3f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28863,6 +28863,11 @@
     keys = [ { fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE"; } ];
     matrix = "@qe7ftcyrpg:matrix.org";
   };
+  stinmark = {
+    github = "stinmark";
+    githubId = 167645394;
+    name = "Austine Mark";
+  };
   stites = {
     email = "sam@stites.io";
     github = "stites";
