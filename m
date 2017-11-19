From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] iosevka: add ttuegel to maintainers
Date: Sun, 19 Nov 2017 18:33:41 +0000
Message-ID: <31835.patch.0a6b3492eeaf@nixpkgs.nixlore.dev>
In-Reply-To: <31835@nixpkgs.nixlore.dev>
References: <31835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31835/commits/0a6b3492eeafaff36f6f721b7661db504c863103
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index c6c0c121dbc4..6c072c16d275 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation {
     '';
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ cstrahan jfrankenau ];
+    maintainers = with maintainers; [ cstrahan jfrankenau ttuegel ];
   };
 }
