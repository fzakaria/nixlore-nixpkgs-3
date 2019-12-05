From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] websocat: add filalex77 to maintainers
Date: Thu, 05 Dec 2019 16:44:06 +0000
Message-ID: <75053.patch.b43fb287eb53@nixpkgs.nixlore.dev>
In-Reply-To: <75053@nixpkgs.nixlore.dev>
References: <75053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75053/commits/b43fb287eb53f8e764963de3b5269bbfd1ed2a7f
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/websocat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/websocat/default.nix b/pkgs/tools/misc/websocat/default.nix
index 488193685dc9..f682bb3d2eba 100644
--- a/pkgs/tools/misc/websocat/default.nix
+++ b/pkgs/tools/misc/websocat/default.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
     description = "Command-line client for WebSockets (like netcat/socat)";
     homepage = "https://github.com/vi/websocat";
     license = licenses.mit;
-    maintainers = [ maintainers.thoughtpolice ];
+    maintainers = with maintainers; [ thoughtpolice filalex77 ];
     platforms = platforms.all;
   };
 }
