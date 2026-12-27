From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strata-cli: 0.2.40 -> 0.2.44
Date: Sun, 27 Dec 2026 12:40:03 +0000
Message-ID: <608030.patch.74903d52656d@nixpkgs.nixlore.dev>
In-Reply-To: <608030@nixpkgs.nixlore.dev>
References: <608030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608030/commits/74903d52656de5a9ee045a48b6c863b88fc33a06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strata-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/strata-cli/package.nix b/pkgs/by-name/st/strata-cli/package.nix
index 28622a4d6575..eca7363d1359 100644
--- a/pkgs/by-name/st/strata-cli/package.nix
+++ b/pkgs/by-name/st/strata-cli/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "strata-cli";
-  version = "0.2.40";
+  version = "0.2.44";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Niko1221";
     repo = "Strata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8lhTrnf6jbnPrZYgoqADxSPjS8g3driffUm0sJe1dJg=";
+    hash = "sha256-pVgvqfF5INo0LFcosOcFzNHYH1freP95zX2vzYpogic=";
   };
 
   dependencies = with python3Packages; [
