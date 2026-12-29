From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass-mac: 6.12.7.2787 -> 6.14.0.2915
Date: Tue, 29 Dec 2026 05:41:57 +0000
Message-ID: <608814.patch.10ecefe324e8@nixpkgs.nixlore.dev>
In-Reply-To: <608814@nixpkgs.nixlore.dev>
References: <608814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608814/commits/10ecefe324e8f61fc5ec66659aab15890ec7c00c
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enpass-mac/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enpass-mac/package.nix b/pkgs/by-name/en/enpass-mac/package.nix
index 47988562deb4..72c65c75366a 100644
--- a/pkgs/by-name/en/enpass-mac/package.nix
+++ b/pkgs/by-name/en/enpass-mac/package.nix
@@ -17,11 +17,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "enpass-mac";
-  version = "6.12.7.2787";
+  version = "6.14.0.2915";
 
   src = fetchurl {
     url = "https://dl.enpass.io/stable/mac/package/${finalAttrs.version}/Enpass.pkg";
-    hash = "sha256-99U/7FgmK7aHSbKniktg8SXnL7pvX/Qzzo2iAOvq1A8=";
+    hash = "sha256-k/DZ/HZG0aNcKZwsqMjAXsgzJ/ZC1Onl7sb10KfmP0U=";
   };
 
   dontPatch = true;
