From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] distrho-ports: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:13 +0000
Message-ID: <607829.patch.75563915f241@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/75563915f24194e8ab333566d483aed783581533
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distrho-ports/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index 38e41ecb1e78..4be79296c02f 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -32,7 +32,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "distrho-ports";
-  version = "2021-03-15-unstable-2025-08-15";
+  version = "0-unstable-2025-08-15";
 
   src = fetchFromGitHub {
     owner = "DISTRHO";
