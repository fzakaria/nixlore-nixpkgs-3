From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.4.30-2 -> 0.4.31-1
Date: Tue, 15 Dec 2026 21:28:04 +0000
Message-ID: <602961.patch.4270dd507117@nixpkgs.nixlore.dev>
In-Reply-To: <602961@nixpkgs.nixlore.dev>
References: <602961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602961/commits/4270dd50711768c4e1955efde7b1503e5c497161
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index e2b498986235..94e548bcf8f0 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-linux = "0.4.30-2";
-  hash_aarch64-linux = "sha256-Da+WGKYlNbVf0wERYYsriKDzZUTlfJj6+Gqe8gNQ48A=";
-  version_aarch64-darwin = "0.4.30-2";
-  hash_aarch64-darwin = "sha256-AUaZNvzTkxlsG4qDss9bIgtPZowOXuj8mfWgLPN85mY=";
-  version_x86_64-linux = "0.4.30-2";
-  hash_x86_64-linux = "sha256-MI10eQ07RB6KMCnpbGmT9EMJ2jzDVLPw5G7pwQovSUQ=";
+  version_aarch64-linux = "0.4.31-1";
+  hash_aarch64-linux = "sha256-NNUOIYQxnMUL7tgU12kIouk2AEg8ptKEYU7nNHMfaGQ=";
+  version_aarch64-darwin = "0.4.31-1";
+  hash_aarch64-darwin = "sha256-YFpFRj7sE8Eimy7ARPSgn4qfCw1P0lBpMgfOuafCw80=";
+  version_x86_64-linux = "0.4.31-1";
+  hash_x86_64-linux = "sha256-Dov7eO1sDRkP/rhXQR0Jr4Bm8ofZHP8EN8hrdBqUbvs=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
