From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gefyra: 2.5.11 -> 2.6.0
Date: Sat, 19 Dec 2026 13:09:52 +0000
Message-ID: <604649.patch.5bb7d269cdd4@nixpkgs.nixlore.dev>
In-Reply-To: <604649@nixpkgs.nixlore.dev>
References: <604649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604649/commits/5bb7d269cdd4f4be4b3294911564af91601ccca8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gefyra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
index f6aaad1f536a..86ad74ed746b 100644
--- a/pkgs/by-name/ge/gefyra/package.nix
+++ b/pkgs/by-name/ge/gefyra/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gefyra";
-  version = "2.5.11";
+  version = "2.6.0";
 
   src = fetchzip {
     url = "https://github.com/gefyrahq/gefyra/releases/download/${finalAttrs.version}/gefyra-${finalAttrs.version}-linux-amd64.zip";
-    hash = "sha256-sXrTRv5KsfKQfPxihURv+jinmZg/GBjdMA8dVKr9dzk=";
+    hash = "sha256-45yf1t36+XuBwUINYf/SLjz0shLvwqh6KtIkbWyICqE=";
     stripRoot = false;
   };
 
