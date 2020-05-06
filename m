From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] git-lfs: add marsam to maintainers
Date: Wed, 06 May 2020 07:37:46 +0000
Message-ID: <87067.patch.7156ab6d858f@nixpkgs.nixlore.dev>
In-Reply-To: <87067@nixpkgs.nixlore.dev>
References: <87067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87067/commits/7156ab6d858fdece45174ef449594ee508a55b43
X-GitHub-Login: W95Psp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-lfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index 86d9ac90d8f1..f5b844d0ce70 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -31,6 +31,6 @@ buildGoPackage rec {
     description = "Git extension for versioning large files";
     homepage    = "https://git-lfs.github.com/";
     license     = [ licenses.mit ];
-    maintainers = [ maintainers.twey ];
+    maintainers = [ maintainers.twey maintainers.marsam ];
   };
 }
