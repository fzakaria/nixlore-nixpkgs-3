From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xmloscopy: buildInputs -> nativeBuildInputs
Date: Tue, 06 Aug 2019 01:56:41 +0000
Message-ID: <66146.patch.4ec201e7b73d@nixpkgs.nixlore.dev>
In-Reply-To: <66146@nixpkgs.nixlore.dev>
References: <66146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66146/commits/4ec201e7b73d2ccc30a65e0c1f9183e76c229510
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xml/xmloscopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/xml/xmloscopy/default.nix b/pkgs/tools/text/xml/xmloscopy/default.nix
index 6088df90bd9e..5d085e411963 100644
--- a/pkgs/tools/text/xml/xmloscopy/default.nix
+++ b/pkgs/tools/text/xml/xmloscopy/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
   pname = "xmloscopy";
   version = "0.1.3";
 
-  buildInputs = [
+  nativeBuildInputs = [
     makeWrapper
     dev_only_shellcheck
   ];
