From: "Jonathan C. Otsuka" <djgoku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump elixir to latest version 1.5.2.
Date: Wed, 08 Nov 2017 03:24:41 +0000
Message-ID: <31379.patch.83a37126f2b6@nixpkgs.nixlore.dev>
In-Reply-To: <31379@nixpkgs.nixlore.dev>
References: <31379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31379/commits/83a37126f2b62a78c516591dc4820e7efb7fb24c
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.5.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.5.nix b/pkgs/development/interpreters/elixir/1.5.nix
index e85d25002235..1e17c9db798c 100644
--- a/pkgs/development/interpreters/elixir/1.5.nix
+++ b/pkgs/development/interpreters/elixir/1.5.nix
@@ -1,7 +1,9 @@
 { mkDerivation }:
 
+# to generate sha256 use nix-prefetch-git git@github.com:elixir-lang/elixir.git --rev 05418eaa4bf4fa8473900741252d93d76ed3307b
+
 mkDerivation rec {
-  version = "1.5.1";
-  sha256 = "0q0zr3v9cyb7p9aab8v038hnjm84nf9b60kikffp6w9rfqqqf767";
+  version = "1.5.2";
+  sha256 = "0ng7z2gz1c8lkn07fric18b3awcw886s9xb864kmnn2iah5gc65j";
   minimumOTPVersion = "18";
 }
