From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] passwdqc: remove meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:07 +0000
Message-ID: <608806.patch.df413b4ceada@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/df413b4ceadad33ff5e11db57d385bc4d5638899
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/pa/passwdqc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
index e0d48f7361e9..667588d12f2a 100644
--- a/pkgs/by-name/pa/passwdqc/package.nix
+++ b/pkgs/by-name/pa/passwdqc/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Passphrase strength checking and enforcement";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    mainProgram = "passwdqc";
     platforms = lib.platforms.unix;
   };
 })
