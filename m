From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] healthchecks: 5.0.3 -> 5.1
Date: Sun, 27 Dec 2026 22:18:41 +0000
Message-ID: <608243.patch.fcfa70336831@nixpkgs.nixlore.dev>
In-Reply-To: <608243@nixpkgs.nixlore.dev>
References: <608243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608243/commits/fcfa70336831b86ab596c6625c17a7e5c6ac21aa
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227221841.Vj64DHVMIuECVpebxi6aZw6UrmDIZ7um2mFY5IbQqE8@z>

* diff: https://github.com/healthchecks/healthchecks/compare/v5.0.3...v5.1
* changelog: https://github.com/healthchecks/healthchecks/releases/tag/v5.1

Supersedes: #605263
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
