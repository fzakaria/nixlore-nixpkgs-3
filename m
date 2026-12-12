From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elinks: 0.20.0 -> 0.20.1.1
Date: Sat, 12 Dec 2026 14:40:11 +0000
Message-ID: <601380.patch.e3a20b6c9513@nixpkgs.nixlore.dev>
In-Reply-To: <601380@nixpkgs.nixlore.dev>
References: <601380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601380/commits/e3a20b6c951388a6bc5ed190ea23d29d8ffe493f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elinks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elinks/package.nix b/pkgs/by-name/el/elinks/package.nix
index 5f24438ac799..5749900ccfcd 100644
--- a/pkgs/by-name/el/elinks/package.nix
+++ b/pkgs/by-name/el/elinks/package.nix
@@ -43,13 +43,13 @@ assert enablePython -> python != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elinks";
-  version = "0.20.0";
+  version = "0.20.1.1";
 
   src = fetchFromGitHub {
     owner = "rkd77";
     repo = "elinks";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oh9nArQ8dkYL4fLSjnnCHbSnxNxJnQmAWD/6Nu7OiiQ=";
+    hash = "sha256-pLls+9u4OZyNu/3gsKFzFt2LVlDFZiuJmV3QnbL7MKw=";
   };
 
   outputs = [
