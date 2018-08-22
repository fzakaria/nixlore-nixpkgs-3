From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elixir_1_6: fix minimum OTP version
Date: Wed, 22 Aug 2018 22:05:44 +0000
Message-ID: <45489.patch.7fa62f2df0c4@nixpkgs.nixlore.dev>
In-Reply-To: <45489@nixpkgs.nixlore.dev>
References: <45489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45489/commits/7fa62f2df0c416ab520ba34290d2c91c6ab2539e
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/1.6.nix b/pkgs/development/interpreters/elixir/1.6.nix
index fa631ebb3876..ebd6a7ea5110 100644
--- a/pkgs/development/interpreters/elixir/1.6.nix
+++ b/pkgs/development/interpreters/elixir/1.6.nix
@@ -3,5 +3,5 @@
 mkDerivation rec {
   version = "1.6.5";
   sha256 = "0il1fraz6c8qbqv4wrp16jqrkf3xglfa9f3sdm6q4vv8kjf3lxxb";
-  minimumOTPVersion = "18";
+  minimumOTPVersion = "19";
 }
