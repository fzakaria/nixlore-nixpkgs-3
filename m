From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] readline80: add myself to maintainers list
Date: Tue, 08 Jan 2019 06:00:39 +0000
Message-ID: <53628.patch.4d24a84d8248@nixpkgs.nixlore.dev>
In-Reply-To: <53628@nixpkgs.nixlore.dev>
References: <53628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53628/commits/4d24a84d8248138cc9403fafffeeeec1330c48f6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/8.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/readline/8.0.nix b/pkgs/development/libraries/readline/8.0.nix
index 8eb2fb8969b9..eefef9727663 100644
--- a/pkgs/development/libraries/readline/8.0.nix
+++ b/pkgs/development/libraries/readline/8.0.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
 
     license = licenses.gpl3Plus;
 
-    maintainers = [ maintainers.vanschelven ];
+    maintainers = with maintainers; [ vanschelven dtzWill ];
 
     platforms = platforms.unix;
     branch = "8.0";
