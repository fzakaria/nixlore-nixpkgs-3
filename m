From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: 0.4.31-1 -> 0.4.32-3
Date: Sun, 27 Dec 2026 20:59:56 +0000
Message-ID: <608213.patch.7163315d642d@nixpkgs.nixlore.dev>
In-Reply-To: <608213@nixpkgs.nixlore.dev>
References: <608213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608213/commits/7163315d642df479f313693627e72f13174c7828
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index 94e548bcf8f0..d4f4dd2b3883 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,12 +7,12 @@
 let
   pname = "lmstudio";
 
-  version_aarch64-linux = "0.4.31-1";
-  hash_aarch64-linux = "sha256-NNUOIYQxnMUL7tgU12kIouk2AEg8ptKEYU7nNHMfaGQ=";
-  version_aarch64-darwin = "0.4.31-1";
-  hash_aarch64-darwin = "sha256-YFpFRj7sE8Eimy7ARPSgn4qfCw1P0lBpMgfOuafCw80=";
-  version_x86_64-linux = "0.4.31-1";
-  hash_x86_64-linux = "sha256-Dov7eO1sDRkP/rhXQR0Jr4Bm8ofZHP8EN8hrdBqUbvs=";
+  version_aarch64-linux = "0.4.32-3";
+  hash_aarch64-linux = "sha256-eHi/uFd7BV+51Lg0Q/CY+AZebHVATpNps7hY7B3dEC8=";
+  version_aarch64-darwin = "0.4.32-3";
+  hash_aarch64-darwin = "sha256-Ww7KV4U5USv+iBWbGcIcqAjUT4xv6HKVRWr+7/Gc76I=";
+  version_x86_64-linux = "0.4.32-3";
+  hash_x86_64-linux = "sha256-ljcWLzNsWe2NJCwe7ka80iaVucglQMTU7v056bF+BKU=";
 
   meta = {
     description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
