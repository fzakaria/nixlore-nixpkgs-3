From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! python3Packages.isochron: init at 0.1.0
Date: Sun, 18 Oct 2026 20:20:39 +0000
Message-ID: <575738.patch.aadc9de96314@nixpkgs.nixlore.dev>
In-Reply-To: <575738@nixpkgs.nixlore.dev>
References: <575738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575738/commits/aadc9de96314b83096e790c0a708cd09f837c17d
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isochron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/isochron/default.nix b/pkgs/development/python-modules/isochron/default.nix
index 6c59f4f68caf..92c8fea43f59 100644
--- a/pkgs/development/python-modules/isochron/default.nix
+++ b/pkgs/development/python-modules/isochron/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/agentine/isochron";
     changelog = "https://github.com/agentine/isochron/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ];
+    teams = [ lib.teams.geospatial ];
     mainProgram = "isochron";
   };
 })
