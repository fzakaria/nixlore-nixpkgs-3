From: "Puneet Arora" <parora@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] updating sha256
Date: Tue, 15 Aug 2017 22:22:41 +0000
Message-ID: <28306.patch.7f38ad69725a@nixpkgs.nixlore.dev>
In-Reply-To: <28306@nixpkgs.nixlore.dev>
References: <28306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28306/commits/7f38ad69725a6a841618be097ff42ee4146f63a4
X-GitHub-Login: puneetar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/subversion/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index 039e7db9fe40..0a5a3fbd0c64 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -110,6 +110,6 @@ in {
 
   subversion19 = common {
     version = "1.9.7";
-    sha256 = "c3b118333ce12e501d509e66bb0a47bcc34d053990acab45559431ac3e491623";
+    sha256 = "08qn94zaqcclam2spb4h742lvhxw8w5bnrlya0fm0bp17hriicf3";
   };
 }
