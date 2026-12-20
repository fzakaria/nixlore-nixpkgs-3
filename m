From: "Muhammad Talal Anwar" <noreply@talal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ia-writer-duospace: add talal as maintainer
Date: Sun, 20 Dec 2026 21:12:39 +0000
Message-ID: <605214.patch.a754355846e0@nixpkgs.nixlore.dev>
In-Reply-To: <605214@nixpkgs.nixlore.dev>
References: <605214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605214/commits/a754355846e08bbb5bb7b064f15e26b4b8b15483
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220211239.rX3c2K7pl0yCuypjWgfj9xH88W_ONZtxaPDoP71x7lg@z>

---
 pkgs/by-name/ia/ia-writer-duospace/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ia/ia-writer-duospace/package.nix b/pkgs/by-name/ia/ia-writer-duospace/package.nix
index aea39c017bd5..422f2bbb036e 100644
--- a/pkgs/by-name/ia/ia-writer-duospace/package.nix
+++ b/pkgs/by-name/ia/ia-writer-duospace/package.nix
@@ -29,6 +29,6 @@ stdenvNoCC.mkDerivation {
     homepage = "https://ia.net/topics/in-search-of-the-perfect-writing-font";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.talal ];
   };
 }
