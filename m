From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/42] mi2ly: mark as broken
Date: Tue, 10 Apr 2018 20:20:01 +0000
Message-ID: <38702.patch.386772b665a5@nixpkgs.nixlore.dev>
In-Reply-To: <38702@nixpkgs.nixlore.dev>
References: <38702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38702/commits/386772b665a51b90faaec2e4f8843c428e65455d
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mi2ly/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/mi2ly/default.nix b/pkgs/applications/audio/mi2ly/default.nix
index fa4ea6343e91..4dfc7b13046e 100644
--- a/pkgs/applications/audio/mi2ly/default.nix
+++ b/pkgs/applications/audio/mi2ly/default.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation {
     license = stdenv.lib.licenses.gpl2Plus ;
     maintainers = [stdenv.lib.maintainers.raskin];
     platforms = stdenv.lib.platforms.linux;
+    broken = true; # 2018-04-11
   };
 }
