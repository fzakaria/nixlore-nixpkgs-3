From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@andre-bubel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: 1.5.1 -> 1.7.0
Date: Fri, 28 Apr 2017 17:55:10 +0000
Message-ID: <25294.patch.9b8d442bf538@nixpkgs.nixlore.dev>
In-Reply-To: <25294@nixpkgs.nixlore.dev>
References: <25294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25294/commits/9b8d442bf538443ce0ca1eb4d0ac7444455fd456
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/udiskie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/udiskie/default.nix b/pkgs/applications/misc/udiskie/default.nix
index 6a326dba39c6..84ecf18c5ae5 100644
--- a/pkgs/applications/misc/udiskie/default.nix
+++ b/pkgs/applications/misc/udiskie/default.nix
@@ -4,13 +4,13 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "udiskie-${version}";
-  version = "1.5.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "coldfix";
     repo = "udiskie";
     rev = version;
-    sha256 = "01x5fvllb262x6r3547l23z7p6hr7ddz034bkhmj2cqmf83sxwxd";
+    sha256 = "1dvfhf0d79al0vnrwdknfiy2297m3f7fgn7syr85p29hd6260jnv";
   };
 
   buildInputs = [
