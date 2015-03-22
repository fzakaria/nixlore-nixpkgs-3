From: "Antoine R. Dumont" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update to latest org-trello stable (0.6.9.3)
Date: Sun, 22 Mar 2015 09:55:41 +0000
Message-ID: <6930.patch.412379223947@nixpkgs.nixlore.dev>
In-Reply-To: <6930@nixpkgs.nixlore.dev>
References: <6930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6930/commits/412379223947b4c18203085cff583be9495eb233
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index fd536bb31817..a5a087e16add 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -746,12 +746,12 @@ let self = _self // overrides;
 
   org-trello = melpaBuild rec {
     pname = "org-trello";
-    version = "0.6.9.2";
+    version = "0.6.9.3";
     src = fetchFromGitHub {
       owner = "org-trello";
       repo = pname;
-      rev = "5656f32d3624b3c82014658aef88ffa47c0fca7b";
-      sha256 = "0781prmxbx3lmylma63vw80rix7dmhy8861jz4cbqmkfid6d3x73";
+      rev = "f1e1401a373dd492eee49fb131b1cd66b3a9ac37";
+      sha256 = "003gdh8rgdl3k8h20wgbciqyacyqr64w1wfdqvwm9qdz414q5yj3";
     };
     packageRequires = [ request-deferred deferred dash s ];
     files = [ "org-trello-*.el" ];
