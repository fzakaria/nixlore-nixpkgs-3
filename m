From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] namecoind: set mainProgram
Date: Sat, 19 Dec 2026 23:28:05 +0000
Message-ID: <604850.patch.9fda0cb7dedf@nixpkgs.nixlore.dev>
In-Reply-To: <604850@nixpkgs.nixlore.dev>
References: <604850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604850/commits/9fda0cb7dedfdbf14403e4821c5a643b63256e85
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 773cc6b1dad2..a6389f5deda6 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Decentralized open source information registration and transfer system based on the Bitcoin cryptocurrency";
     homepage = "https://namecoin.org";
+    mainProgram = "namecoin";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.lukas-sgx ];
     platforms = lib.platforms.linux;
