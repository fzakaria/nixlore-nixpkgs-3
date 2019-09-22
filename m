From: "Eric Ren" <546296+rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] updated homepage. removed unneeded `goPackagePath`
Date: Sun, 22 Sep 2019 01:09:36 +0000
Message-ID: <69233.patch.bbec7b948935@nixpkgs.nixlore.dev>
In-Reply-To: <69233@nixpkgs.nixlore.dev>
References: <69233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69233/commits/bbec7b948935556b90ae5e09218efb279f235cb6
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/version-control/lefthook/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/version-control/lefthook/default.nix b/pkgs/development/tools/version-control/lefthook/default.nix
index 663b88f1e229..04ba4c7c48fd 100644
--- a/pkgs/development/tools/version-control/lefthook/default.nix
+++ b/pkgs/development/tools/version-control/lefthook/default.nix
@@ -4,7 +4,6 @@ buildGoModule rec {
   pname = "lefthook";
   version = "0.6.3";
 
-  goPackagePath = "github.com/Arkweid/lefthook";
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "Arkweid";
@@ -16,7 +15,7 @@ buildGoModule rec {
 
   meta = with stdenv.lib; {
     description = "Fast and powerful Git hooks manager for any type of projects";
-    homepage = https://evilmartians.com/chronicles/lefthook-knock-your-teams-code-back-into-shape?utm_source=lefthook;
+    homepage = "https://github.com/Arkweid/lefthook";
     license = licenses.mit;
     maintainers = with maintainers; [ rencire ];
   };
