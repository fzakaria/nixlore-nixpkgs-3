From: "Ying Kanyang (Harry Ying)" <lexuge3yky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libupnp: 1.8.4 -> 1.12.0
Date: Thu, 26 Mar 2020 14:07:25 +0000
Message-ID: <83427.patch.c03696b7f71e@nixpkgs.nixlore.dev>
In-Reply-To: <83427@nixpkgs.nixlore.dev>
References: <83427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83427/commits/c03696b7f71e9d3a2b883fadc3bc83e636ed90a0
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pupnp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pupnp/default.nix b/pkgs/development/libraries/pupnp/default.nix
index b62202109194..b616b898a6e0 100644
--- a/pkgs/development/libraries/pupnp/default.nix
+++ b/pkgs/development/libraries/pupnp/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, stdenv, autoreconfHook }:
+{ fetchFromGitHub, stdenv, autoreconfHook, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "libupnp";
