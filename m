From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] bash5: add myself to maintainer list
Date: Tue, 08 Jan 2019 06:00:38 +0000
Message-ID: <53628.patch.c9b95f54bcb4@nixpkgs.nixlore.dev>
In-Reply-To: <53628@nixpkgs.nixlore.dev>
References: <53628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53628/commits/c9b95f54bcb481abd100b1bf6ef3525585ba88b5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.0.nix b/pkgs/shells/bash/5.0.nix
index 7aee7745ec78..ab997eb6985b 100644
--- a/pkgs/shells/bash/5.0.nix
+++ b/pkgs/shells/bash/5.0.nix
@@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
 
     platforms = platforms.all;
 
-    maintainers = [ maintainers.peti ];
+    maintainers = with maintainers; [ peti dtzWill ];
   };
 
   passthru = {
