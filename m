From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Transporter: clarify description
Date: Sun, 27 May 2018 02:28:55 +0000
Message-ID: <41127.patch.95909aca00c2@nixpkgs.nixlore.dev>
In-Reply-To: <41127@nixpkgs.nixlore.dev>
References: <41127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41127/commits/95909aca00c28fe07d59b52cf5a8f0df7d3e5109
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/transporter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/transporter/default.nix b/pkgs/applications/networking/transporter/default.nix
index e0c1fa802906..141c40f3b84e 100644
--- a/pkgs/applications/networking/transporter/default.nix
+++ b/pkgs/applications/networking/transporter/default.nix
@@ -62,7 +62,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Simple file sharing app for elementary OS";
+    description = "Simple magic-wormhole client";
     homepage    = https://github.com/bleakgrey/Transporter;
     license     = licenses.gpl3;
     maintainers = with maintainers; [ worldofpeace ];
