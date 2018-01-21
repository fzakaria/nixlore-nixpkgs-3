From: "Scott Brown" <brown131@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update hy to latest version
Date: Sun, 21 Jan 2018 20:13:59 +0000
Message-ID: <34116.patch.eb358ba43bfc@nixpkgs.nixlore.dev>
In-Reply-To: <34116@nixpkgs.nixlore.dev>
References: <34116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34116/commits/eb358ba43bfcece83a1d21b614bf09612d3cf162
X-GitHub-Login: brown131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/hy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
index 3cafd956277a..41e5e3d93be6 100644
--- a/pkgs/development/interpreters/hy/default.nix
+++ b/pkgs/development/interpreters/hy/default.nix
@@ -2,7 +2,7 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "hy-${version}";
-  version = "0.12.1";
+  version = "0.13.1";
 
   src = fetchurl {
     url = "mirror://pypi/h/hy/${name}.tar.gz";
