From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/35] topfew: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:16 +0000
Message-ID: <608806.patch.2ff1d55957c4@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/2ff1d55957c4a128b25f73fee3ae0538041bcc45
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/to/topfew/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/topfew/package.nix b/pkgs/by-name/to/topfew/package.nix
index 906bd91cfaa2..d6f0df283a5a 100644
--- a/pkgs/by-name/to/topfew/package.nix
+++ b/pkgs/by-name/to/topfew/package.nix
@@ -35,6 +35,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/timbray/topfew";
     maintainers = with lib.maintainers; [ liberodark ];
     license = lib.licenses.gpl3Only;
-    mainProgram = "tf";
+    mainProgram = "topfew";
   };
 })
