From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xmloscopy: name -> pname
Date: Tue, 06 Aug 2019 01:56:40 +0000
Message-ID: <66146.patch.b8c0210fccba@nixpkgs.nixlore.dev>
In-Reply-To: <66146@nixpkgs.nixlore.dev>
References: <66146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66146/commits/b8c0210fccbaf840fd5152aa3c8639dafdd5e7c6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xml/xmloscopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/xml/xmloscopy/default.nix b/pkgs/tools/text/xml/xmloscopy/default.nix
index e9141bb07db6..6088df90bd9e 100644
--- a/pkgs/tools/text/xml/xmloscopy/default.nix
+++ b/pkgs/tools/text/xml/xmloscopy/default.nix
@@ -5,7 +5,7 @@ fzf, coreutils, libxml2, libxslt, jing, findutils, gnugrep, gnused,
 docbook5
 }:
 stdenv.mkDerivation rec {
-  name = "xmloscopy-${version}";
+  pname = "xmloscopy";
   version = "0.1.3";
 
   buildInputs = [
