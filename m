From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixup: Missing terminating quote
Date: Thu, 15 Jan 2015 15:40:10 +0000
Message-ID: <5784.patch.ee06c5994425@nixpkgs.nixlore.dev>
In-Reply-To: <5784@nixpkgs.nixlore.dev>
References: <5784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5784/commits/ee06c5994425472fdd7c6560cad505684b35510b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/stag/default.nix b/pkgs/applications/misc/stag/default.nix
index aad857b25732..a89b0ce96a0a 100644
--- a/pkgs/applications/misc/stag/default.nix
+++ b/pkgs/applications/misc/stag/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://github.com/seenaburns/stag";
-    description = "Terminal streaming bar graph passed through stdin.;
+    description = "Terminal streaming bar graph passed through stdin";
     license = stdenv.lib.licenses.bsdOriginal;
 
     # FIXME: waiting on PR #5773 for maintainer entry
