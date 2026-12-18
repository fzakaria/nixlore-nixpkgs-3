From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.*: add libx11 to platform libs
Date: Fri, 18 Dec 2026 09:12:37 +0000
Message-ID: <604117.patch.cb51b513bcd6@nixpkgs.nixlore.dev>
In-Reply-To: <604117@nixpkgs.nixlore.dev>
References: <604117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604117/commits/cb51b513bcd6603326f2a3a603117ea811922cf7
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/builder/linux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index 22c29784703b..d55a9b39afa2 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -100,6 +100,7 @@ lib.extendMkDerivation {
         e2fsprogs
         libnotify
         libsecret
+        libx11
         udev
         # keep-sorted end
       ];
