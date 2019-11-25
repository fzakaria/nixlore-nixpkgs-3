From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] The github repo has moved
Date: Mon, 25 Nov 2019 09:54:50 +0000
Message-ID: <74125.patch.9ca11c90f3c9@nixpkgs.nixlore.dev>
In-Reply-To: <74125@nixpkgs.nixlore.dev>
References: <74125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74125/commits/9ca11c90f3c92d22fa6fd231a189183cf1d93c5b
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/wasmtime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 7b263b5c9aa5..0cdf1aae3f7c 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -5,7 +5,7 @@ rustPlatform.buildRustPackage {
   version = "20191111";
 
   src = fetchFromGitHub {
-    owner = "CraneStation";
+    owner = "bytecodealliance";
     repo = "wasmtime";
     rev = "0006a2af954eba74c79885cb1fe8cdeb68f531c1";
     sha256 = "0lf3pdkjxcrjmjic7xxyjl5dka3arxi809sp9hm4hih5p2fhf2gw";
