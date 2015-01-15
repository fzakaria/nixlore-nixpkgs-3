From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fixup: set maintainer
Date: Thu, 15 Jan 2015 15:40:11 +0000
Message-ID: <5784.patch.261f596335f3@nixpkgs.nixlore.dev>
In-Reply-To: <5784@nixpkgs.nixlore.dev>
References: <5784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5784/commits/261f596335f371fbdc35e168578fff93f4f2d031
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stag/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/stag/default.nix b/pkgs/applications/misc/stag/default.nix
index a89b0ce96a0a..8856e5be52fa 100644
--- a/pkgs/applications/misc/stag/default.nix
+++ b/pkgs/applications/misc/stag/default.nix
@@ -19,8 +19,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/seenaburns/stag";
     description = "Terminal streaming bar graph passed through stdin";
     license = stdenv.lib.licenses.bsdOriginal;
-
-    # FIXME: waiting on PR #5773 for maintainer entry
-    #maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
   };
 }
