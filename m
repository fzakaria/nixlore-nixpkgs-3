From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gftools: 0.10.10 -> 0.10.11
Date: Sat, 19 Dec 2026 02:32:47 +0000
Message-ID: <604487.patch.417fc8b6823c@nixpkgs.nixlore.dev>
In-Reply-To: <604487@nixpkgs.nixlore.dev>
References: <604487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604487/commits/417fc8b6823c8af182c7144781203efc4b767082
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index 0df093648f7a..3f7c834772dc 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -60,14 +60,14 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.10.10";
+  version = "0.10.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-7hNjer0bfc/g1AI052EWpM73XwT4cP9TrYa+rcU8Q6M=";
+    hash = "sha256-U04YhhphXypfilOHTgyv4XMUHxE+P/ocaHm+gH6JBnw=";
   };
 
   postPatch = ''
