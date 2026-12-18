From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emilua: 0.12.2 -> 0.12.5
Date: Fri, 18 Dec 2026 05:01:50 +0000
Message-ID: <604064.patch.bf3c339928ce@nixpkgs.nixlore.dev>
In-Reply-To: <604064@nixpkgs.nixlore.dev>
References: <604064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604064/commits/bf3c339928ce7435cb153116cf4cce44be5c05a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 44141623b74e..b1f36df7c0e7 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -33,13 +33,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "emilua";
-  version = "0.12.2";
+  version = "0.12.5";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "emilua";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OrgHBDuPBqqo2enaiuhrFPRK06LsEo1xuQLKOHpHZDI=";
+    hash = "sha256-ZRy4kQQhZDA0UfdRnChUDOauHpPy5Yx/C8lapCqsCi8=";
   };
 
   propagatedBuildInputs = [
