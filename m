From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elixir_1_7: fix minimum OTP version
Date: Wed, 22 Aug 2018 22:05:45 +0000
Message-ID: <45489.patch.b16e1e63cb66@nixpkgs.nixlore.dev>
In-Reply-To: <45489@nixpkgs.nixlore.dev>
References: <45489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45489/commits/b16e1e63cb667bff5353b1fea5aab8c316471a55
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.7.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/1.7.nix b/pkgs/development/interpreters/elixir/1.7.nix
index 865e5b5e96f3..321a41f50e11 100644
--- a/pkgs/development/interpreters/elixir/1.7.nix
+++ b/pkgs/development/interpreters/elixir/1.7.nix
@@ -3,5 +3,5 @@
 mkDerivation rec {
   version = "1.7.2";
   sha256 = "0wnrx6wlpmr23ypm8za0c4dl952nj4rjylcsdzz0xrma92ylrqfq";
-  minimumOTPVersion = "18";
+  minimumOTPVersion = "19";
 }
