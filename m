From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-translations: 6.8.2 -> 6.8.3
Date: Tue, 15 Dec 2026 13:00:08 +0000
Message-ID: <602762.patch.12a699adc80f@nixpkgs.nixlore.dev>
In-Reply-To: <602762@nixpkgs.nixlore.dev>
References: <602762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602762/commits/12a699adc80f88d71ebae6e9eae0669f2000c9b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-translations/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-translations/package.nix b/pkgs/by-name/ci/cinnamon-translations/package.nix
index 08aa87b68d74..ecad1c58aaf2 100644
--- a/pkgs/by-name/ci/cinnamon-translations/package.nix
+++ b/pkgs/by-name/ci/cinnamon-translations/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-translations";
-  version = "6.8.2";
+  version = "6.8.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-translations";
     tag = finalAttrs.version;
-    hash = "sha256-i5e3OddOUrsvuSlLO4BSLjvQ4v95lfzb0Ncnmfzd7Cw=";
+    hash = "sha256-dBfcxJ/VmKAFpQZsEQWOqUJWlS80UpwRFsoHHbJkJCU=";
   };
 
   nativeBuildInputs = [
