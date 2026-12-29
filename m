From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] paralus-cli: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:06 +0000
Message-ID: <608806.patch.fa8c4bfb649e@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/fa8c4bfb649e3ddd8e6ad86e52e10e4ba50a62d6
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/pa/paralus-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paralus-cli/package.nix b/pkgs/by-name/pa/paralus-cli/package.nix
index 59d87a5c9454..8d8e155023aa 100644
--- a/pkgs/by-name/pa/paralus-cli/package.nix
+++ b/pkgs/by-name/pa/paralus-cli/package.nix
@@ -34,6 +34,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://www.paralus.io/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kashw2 ];
-    mainProgram = "paralus";
+    mainProgram = "cli";
   };
 })
