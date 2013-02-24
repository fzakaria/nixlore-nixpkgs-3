From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] missing semicolon, found after push..
Date: Sun, 24 Feb 2013 10:19:29 +0000
Message-ID: <335.patch.58a9875789aa@nixpkgs.nixlore.dev>
In-Reply-To: <335@nixpkgs.nixlore.dev>
References: <335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335/commits/58a9875789aa7db43ca82e511667e637dddd7a41
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/makemkv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
index 4a1765c7e03c..43482bd97624 100644
--- a/pkgs/applications/video/makemkv/default.nix
+++ b/pkgs/applications/video/makemkv/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
       Program is time-limited -- it will stop functioning after 60 days. You
       can always download the latest version from makemkv.com that will reset the
       expiration date.
-    ''
+    '';
     license = "unfree";
     homepage = http://makemkv.com;
   };
