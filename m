From: "Justin Wood" <justin.k.wood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Elixir 1.6 RC
Date: Thu, 11 Jan 2018 16:05:37 +0000
Message-ID: <33751.patch.4cd40bb06267@nixpkgs.nixlore.dev>
In-Reply-To: <33751@nixpkgs.nixlore.dev>
References: <33751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33751/commits/4cd40bb062672ddeb2a9239d9cbe6057367ffdf1
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.6.nix b/pkgs/development/interpreters/elixir/1.6.nix
index c8b0d904ccd3..168007d22d77 100644
--- a/pkgs/development/interpreters/elixir/1.6.nix
+++ b/pkgs/development/interpreters/elixir/1.6.nix
@@ -1,7 +1,7 @@
 { mkDerivation }:
 
 mkDerivation rec {
-  version = "1.6.0-rc.0";
-  sha256 = "1yfyp7y0mfdbh410xsfkq9a7ai2y22mjh2qn2cvpim76s96qjpw6";
+  version = "1.6.0-rc.1";
+  sha256 = "06g6n9qvv57xa07fyaqhki2y8zw24m3smcjiw1wiw9pzl5a76iby";
   minimumOTPVersion = "18";
 }
