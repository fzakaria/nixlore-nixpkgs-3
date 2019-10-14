From: "cw" <789@webuhu.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir_1_9: 1.9.1 -> 1.9.2
Date: Mon, 14 Oct 2019 06:37:48 +0000
Message-ID: <71103.patch.a99f52e892ed@nixpkgs.nixlore.dev>
In-Reply-To: <71103@nixpkgs.nixlore.dev>
References: <71103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71103/commits/a99f52e892ed5856563caff7f70e0c1c833f7239
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.9.nix b/pkgs/development/interpreters/elixir/1.9.nix
index b9b2400b78b9..2d9fec02e106 100644
--- a/pkgs/development/interpreters/elixir/1.9.nix
+++ b/pkgs/development/interpreters/elixir/1.9.nix
@@ -1,7 +1,7 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "1.9.1";
-  sha256 = "106s2a3dykc5iwfrd5icqd737yfzaz1dw4x5v1j5z2fvf46h96dx";
+  version = "1.9.2";
+  sha256 = "19yn6nx6r627f5zbyc7ckgr96d6b45sgwx95n2gp2imqwqvpj8wc";
   minimumOTPVersion = "20";
 }
