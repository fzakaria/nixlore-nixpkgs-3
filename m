From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protolint: 0.59.1 -> 0.60.0
Date: Mon, 28 Dec 2026 01:45:02 +0000
Message-ID: <608293.patch.953903067635@nixpkgs.nixlore.dev>
In-Reply-To: <608293@nixpkgs.nixlore.dev>
References: <608293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608293/commits/953903067635eb9e4f32e9911d9378d302714fed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protolint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protolint/package.nix b/pkgs/by-name/pr/protolint/package.nix
index 45a377e17a86..81f6b6b69d86 100644
--- a/pkgs/by-name/pr/protolint/package.nix
+++ b/pkgs/by-name/pr/protolint/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "protolint";
-  version = "0.59.1";
+  version = "0.60.0";
 
   src = fetchFromGitHub {
     owner = "yoheimuta";
     repo = "protolint";
     rev = "v${version}";
-    hash = "sha256-A32MJN1/JVb2Mf5bTtrOUTcwbCRWoeGMaWoeonV6lEg=";
+    hash = "sha256-m4twqJI7NyqHl8UywMaLxwt8n5MrcHk9R37d0wwFhdY=";
   };
 
-  vendorHash = "sha256-UyVzBiA2zvv2AQSrjY3SE1G73hvUlIyQaHeQabE1sGo=";
+  vendorHash = "sha256-ooTRKZ5o+kNVMFNAEnQ3E0EaGmE/KwZpmHNOkZ2vdY0=";
 
   # Something about the way we run tests causes issues. It doesn't happen
   # when using "go test" directly:
