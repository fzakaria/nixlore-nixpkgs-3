From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heaptrack: add maintainer evanwporter
Date: Thu, 24 Dec 2026 03:11:27 +0000
Message-ID: <606759.patch.481f197587d8@nixpkgs.nixlore.dev>
In-Reply-To: <606759@nixpkgs.nixlore.dev>
References: <606759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606759/commits/481f197587d89966574c9b70eaf8a0cef8c0a07e
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224031127.MZX2e12WUyii9giVRv12KJ31Kl_9iE68cSGeZ5xEPfc@z>

---
 pkgs/by-name/he/heaptrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index 395ffb4fe2f7..6f7d844d4560 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/KDE/heaptrack";
     license = lib.licenses.lgpl21Plus;
     mainProgram = "heaptrack_gui";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ evanwporter ];
     platforms = lib.platforms.unix;
   };
 }
