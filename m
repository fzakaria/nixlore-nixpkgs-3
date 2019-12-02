From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caddy: add filalex77 to maintainers
Date: Mon, 02 Dec 2019 14:20:50 +0000
Message-ID: <74833.patch.2fbfb0203257@nixpkgs.nixlore.dev>
In-Reply-To: <74833@nixpkgs.nixlore.dev>
References: <74833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74833/commits/2fbfb0203257feeaf869cda6fa3b63b4359f3e0d
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/caddy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index 19cc0b541b3a..2eca465bfd25 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -28,9 +28,9 @@ buildGoModule rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = https://caddyserver.com;
+    homepage = "https://caddyserver.com";
     description = "Fast, cross-platform HTTP/2 web server with automatic HTTPS";
     license = licenses.asl20;
-    maintainers = with maintainers; [ rushmorem fpletz zimbatm ];
+    maintainers = with maintainers; [ rushmorem fpletz zimbatm filalex77 ];
   };
 }
