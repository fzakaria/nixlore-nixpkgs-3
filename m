From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] omegat: use working homepage URL
Date: Tue, 29 Dec 2026 04:37:54 +0000
Message-ID: <608802.patch.6f9ae648b1a6@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/6f9ae648b1a6b1b801ffcae8be3b685fc239bf30
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/om/omegat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omegat/package.nix b/pkgs/by-name/om/omegat/package.nix
index a521cc3c5544..4dc49e085e04 100644
--- a/pkgs/by-name/om/omegat/package.nix
+++ b/pkgs/by-name/om/omegat/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
       tool with fuzzy matching, translation memory, keyword search, glossaries, and
       translation leveraging into updated projects.
     '';
-    homepage = "https://www.omegat.org/";
+    homepage = "https://sourceforge.net/projects/omegat/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ t184256 ];
