From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp-rocm: 1.126.2 -> 1.127
Date: Mon, 21 Dec 2026 15:11:22 +0000
Message-ID: <605577.patch.ff9f284a6a31@nixpkgs.nixlore.dev>
In-Reply-To: <605577@nixpkgs.nixlore.dev>
References: <605577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605577/commits/ff9f284a6a31fe349fc6c88e8be4a024192d7161
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index fc6ce6ceda5d..c74fdc18a91b 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -170,13 +170,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.126.2";
+  version = "1.127";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wEfv330fyqcRu9InDhIimYvRvkAZOs5qiuax/GovVmE=";
+    hash = "sha256-+RybMhACfOulnlRTJWfGFsNCr4eIVPvINLr3Td9IN7E=";
   };
 
   __structuredAttrs = true;
