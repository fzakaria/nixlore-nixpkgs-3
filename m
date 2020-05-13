From: "Sebastien Bariteau" <numkem@numkem.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/tools/the-way/default.nix
Date: Wed, 13 May 2020 01:02:04 +0000
Message-ID: <87710.patch.068ee610f4a5@nixpkgs.nixlore.dev>
In-Reply-To: <87710@nixpkgs.nixlore.dev>
References: <87710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87710/commits/068ee610f4a5149a8e814a06d295012c5ff4efde
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Lassulus <github@lassul.us>
---
 pkgs/development/tools/the-way/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
index 7c688b0e7f8b..ed82b44534af 100644
--- a/pkgs/development/tools/the-way/default.nix
+++ b/pkgs/development/tools/the-way/default.nix
@@ -7,7 +7,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "out-of-cheese-error";
     repo = pname;
-    rev = version;
+    rev = "v${version}";
     sha256 = "02aa4iwwi89r6sj1q5sj74n2cy1rj94yfh39cp97zlx4lam9pj6b";
   };
 
