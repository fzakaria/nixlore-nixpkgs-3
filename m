From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/tools/misc/h/default.nix
Date: Sun, 19 Jan 2020 08:56:51 +0000
Message-ID: <78017.patch.6729a0910550@nixpkgs.nixlore.dev>
In-Reply-To: <78017@nixpkgs.nixlore.dev>
References: <78017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78017/commits/6729a0910550f8b139799a091bc45e23cb698daf
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/misc/h/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/h/default.nix b/pkgs/tools/misc/h/default.nix
index 202302029736..f4897a54cb13 100644
--- a/pkgs/tools/misc/h/default.nix
+++ b/pkgs/tools/misc/h/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
     description = "faster shell navigation of projects";
     homepage = "https://github.com/zimbatm/h";
     license = licenses.mit;
-    maintainers = [ stdenv.lib.maintainers.zimbatm ];
+    maintainers = [ maintainers.zimbatm ];
   };
 }
