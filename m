From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] terraform_0_10: 0.10.0 -> 0.10.2
Date: Sat, 19 Aug 2017 22:35:31 +0000
Message-ID: <28416.patch.9354075b0f04@nixpkgs.nixlore.dev>
In-Reply-To: <28416@nixpkgs.nixlore.dev>
References: <28416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28416/commits/9354075b0f04a739eaad0037e2f4e50fc92c3004
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 8bf4b2a67240..76ed8a569625 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -56,8 +56,8 @@ in {
   };
 
   terraform_0_10 = generic {
-    version = "0.10.0";
-    sha256 = "1z6pmyfh4z5w8k2j46ancc0m9lsiq6d0m56nxj1kawb3n5q9dgds";
+    version = "0.10.2";
+    sha256 = "1q7za7jcfqv914a3ynfl7hrqbgwcahgm418kivjrac6p1q26w502";
     # remove debugging and the -dev postfix in the version
     preBuild = ''
       buildFlagsArray=(
