From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] namecoind: add rnhmjoj as maintainer
Date: Sat, 19 Dec 2026 23:28:06 +0000
Message-ID: <604850.patch.539b66b43a34@nixpkgs.nixlore.dev>
In-Reply-To: <604850@nixpkgs.nixlore.dev>
References: <604850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604850/commits/539b66b43a349ec4c1b8ba0bd773de98388be048
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index a6389f5deda6..0d4ac631ba7d 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -97,7 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://namecoin.org";
     mainProgram = "namecoin";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lukas-sgx ];
+    maintainers = with lib.maintainers; [
+      lukas-sgx
+      rnhmjoj
+    ];
     platforms = lib.platforms.linux;
   };
 })
