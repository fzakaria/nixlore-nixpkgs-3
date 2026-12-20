From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] healthchecks: 5.0.3 -> 5.1
Date: Sun, 20 Dec 2026 23:47:02 +0000
Message-ID: <605263.patch.21eafe433806@nixpkgs.nixlore.dev>
In-Reply-To: <605263@nixpkgs.nixlore.dev>
References: <605263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605263/commits/21eafe433806125be3e3d9af9468b12ceb6d5925
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/healthchecks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
index 83d09e1adc4e..8a027a6b191c 100644
--- a/pkgs/by-name/he/healthchecks/package.nix
+++ b/pkgs/by-name/he/healthchecks/package.nix
@@ -15,14 +15,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "healthchecks";
-  version = "5.0.3";
+  version = "5.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "healthchecks";
     repo = "healthchecks";
     tag = "v${version}";
-    sha256 = "sha256-usTbAmxHr+B6pRKxtOsNobVyJr72sGvWq9kB7vbFRdA=";
+    sha256 = "sha256-snN03WcrJpL9b/vpL0wSso49+hgzEJWLadF1xndRm30=";
   };
 
   propagatedBuildInputs = with py.pkgs; [
