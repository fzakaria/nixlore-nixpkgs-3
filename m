From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tgt: Add JohnAZoidberg as maintainer
Date: Mon, 29 Jul 2019 18:42:11 +0000
Message-ID: <65565.patch.a52376bfba42@nixpkgs.nixlore.dev>
In-Reply-To: <65565@nixpkgs.nixlore.dev>
References: <65565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65565/commits/a52376bfba42eb6fea931f2443b42a205a813a68
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tgt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/tgt/default.nix b/pkgs/tools/networking/tgt/default.nix
index de9af67bf92f..478c1ed35f29 100644
--- a/pkgs/tools/networking/tgt/default.nix
+++ b/pkgs/tools/networking/tgt/default.nix
@@ -54,5 +54,6 @@ stdenv.mkDerivation rec {
     homepage = "http://stgt.sourceforge.net/";
     license = licenses.gpl2;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ johnazoidberg ];
   };
 }
