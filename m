From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeys-audio: 13.60 -> 13.72
Date: Mon, 21 Dec 2026 08:29:42 +0000
Message-ID: <605383.patch.d207f36f7a8d@nixpkgs.nixlore.dev>
In-Reply-To: <605383@nixpkgs.nixlore.dev>
References: <605383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605383/commits/d207f36f7a8d34adfa9e39b5f5201f3b02e1bc8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monkeys-audio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
index 10974d7d7a59..e8babbd87f9a 100644
--- a/pkgs/by-name/mo/monkeys-audio/package.nix
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "13.60";
+  version = "13.72";
   pname = "monkeys-audio";
 
   src = fetchzip {
     url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
-    hash = "sha256-q6cIdLGGDaw4Re4ZwyGCWt3A7rBUfEVuH+V7n1xnbkw=";
+    hash = "sha256-CHOzkNAMHdQxV73aRSVWoj8HI4gLq7affpjQSzQdcj4=";
     stripRoot = false;
   };
 
