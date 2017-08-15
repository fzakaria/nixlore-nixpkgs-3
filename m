From: "Puneet Arora" <parora@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Updating the version and sha256 for subversion 1.9.7
Date: Tue, 15 Aug 2017 22:22:40 +0000
Message-ID: <28306.patch.bfb851642ed7@nixpkgs.nixlore.dev>
In-Reply-To: <28306@nixpkgs.nixlore.dev>
References: <28306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28306/commits/bfb851642ed79d51ac18aeff78121452d57efbfa
X-GitHub-Login: puneetar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/subversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index 586f4c527924..039e7db9fe40 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -109,7 +109,7 @@ in {
   };
 
   subversion19 = common {
-    version = "1.9.6";
-    sha256 = "06dfram53lyfyyqgz1r7c5323qqc6mjcpwi1j402y21lnqgwbjyv";
+    version = "1.9.7";
+    sha256 = "c3b118333ce12e501d509e66bb0a47bcc34d053990acab45559431ac3e491623";
   };
 }
