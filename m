From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-backup: 0.69.1 -> 0.69.2
Date: Mon, 28 Dec 2026 18:48:53 +0000
Message-ID: <608608.patch.4717e416bc3f@nixpkgs.nixlore.dev>
In-Reply-To: <608608@nixpkgs.nixlore.dev>
References: <608608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608608/commits/4717e416bc3f20278c1221e583d31489c29bc0d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-backup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-backup/package.nix b/pkgs/by-name/gi/github-backup/package.nix
index fa38df9f6bef..d2f79f41480f 100644
--- a/pkgs/by-name/gi/github-backup/package.nix
+++ b/pkgs/by-name/gi/github-backup/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "github-backup";
-  version = "0.69.1";
+  version = "0.69.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "josegonzalez";
     repo = "python-github-backup";
     tag = finalAttrs.version;
-    hash = "sha256-T2V3RPWHF9Naew0HZ1h/Xze3oYyu16TwybIkxNTGsxE=";
+    hash = "sha256-y4SkJufg6Lm9p5yTTLcojrAo0ylMLmQNbZBi610pWFI=";
   };
 
   build-system = with python3Packages; [
