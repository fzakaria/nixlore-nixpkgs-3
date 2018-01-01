From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] musescore: Updates homepage URL.
Date: Mon, 01 Jan 2018 04:12:44 +0000
Message-ID: <33263.patch.33f2473e3694@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263/commits/33f2473e3694317650a5b3fd74b12c21616d192e
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit automatically fixes the following problem:

> Homepage link "http://musescore.org/" is a permanent redirect to
> "https://musescore.org/" and should be updated

(Commit automatically made using repology-autofixer)
---
 pkgs/applications/audio/musescore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index 9d6f2fc9c8f9..f56ca009f1e0 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Music notation and composition software";
-    homepage = http://musescore.org/;
+    homepage = https://musescore.org/;
     license = licenses.gpl2;
     platforms = platforms.linux;
     maintainers = [ maintainers.vandenoever ];
