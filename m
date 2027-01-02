From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codechecker-unwrapped: fix pname for MetadataCheck
Date: Sat, 02 Jan 2027 15:17:21 +0000
Message-ID: <610652.patch.9bc4a968ac1c@nixpkgs.nixlore.dev>
In-Reply-To: <610652@nixpkgs.nixlore.dev>
References: <610652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610652/commits/9bc4a968ac1c20e61755f9f9046c1ae08e89fc52
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codechecker-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codechecker-unwrapped/package.nix b/pkgs/by-name/co/codechecker-unwrapped/package.nix
index fc220b5c3783..0c2c5004bb8f 100644
--- a/pkgs/by-name/co/codechecker-unwrapped/package.nix
+++ b/pkgs/by-name/co/codechecker-unwrapped/package.nix
@@ -7,7 +7,7 @@
 # Starting the codechecker server currently breaks with Python 3.14
 # https://github.com/Ericsson/codechecker/issues/4773
 python313Packages.buildPythonApplication (finalAttrs: {
-  pname = "codechecker-unwrapped";
+  pname = "codechecker";
   version = "6.29.3";
   pyproject = true;
 
