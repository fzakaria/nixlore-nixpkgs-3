From: "David Kleuker" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dit: limit to linux
Date: Wed, 25 Apr 2018 20:03:05 +0000
Message-ID: <39505.patch.ea876be53e16@nixpkgs.nixlore.dev>
In-Reply-To: <39505@nixpkgs.nixlore.dev>
References: <39505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39505/commits/ea876be53e1650763ed8f886951e091429140288
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/dit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/dit/default.nix b/pkgs/applications/editors/dit/default.nix
index a012f15d4206..12ca7a071406 100644
--- a/pkgs/applications/editors/dit/default.nix
+++ b/pkgs/applications/editors/dit/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     description = "A console text editor for Unix that you already know how to use";
     homepage = https://hisham.hm/dit/;
     license = licenses.gpl2;
-    platforms = with platforms; unix;
+    platforms = with platforms; linux;
     maintainers = with maintainers; [ davidak ];
   };
 }
