From: "Will Dietz" <github@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] boomerang: be less verbose/explicit, save for problematic upstream
Date: Wed, 23 Oct 2019 17:01:31 +0000
Message-ID: <71833.patch.472832f19c1b@nixpkgs.nixlore.dev>
In-Reply-To: <71833@nixpkgs.nixlore.dev>
References: <71833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71833/commits/472832f19c1b1e1ee4a85cda0aec333a7334b714
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/tools/boomerang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
index 3a6b215e61fa..9e567ef59b0d 100644
--- a/pkgs/development/tools/boomerang/default.nix
+++ b/pkgs/development/tools/boomerang/default.nix
@@ -7,7 +7,7 @@ mkDerivation rec {
   src = fetchFromGitHub {
     owner = "BoomerangDecompiler";
     repo = pname;
-    rev = "refs/tags/v${version}";
+    rev = "v${version}";
     sha256 = "046ba4km8c31kbnllx05nbqhjmk7bpi56d3n8md8bsr98nj21a2j";
   };
 
