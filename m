From: "dyrnade" <gurescicem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] changed maintainer
Date: Fri, 11 Nov 2016 15:07:15 +0000
Message-ID: <20346.patch.87a65283d853@nixpkgs.nixlore.dev>
In-Reply-To: <20346@nixpkgs.nixlore.dev>
References: <20346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20346/commits/87a65283d853beed885addb2383f5fc09fde9192
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/terminix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/terminix/default.nix b/pkgs/applications/misc/terminix/default.nix
index 80d0751dc620..4b1119efbe66 100644
--- a/pkgs/applications/misc/terminix/default.nix
+++ b/pkgs/applications/misc/terminix/default.nix
@@ -60,6 +60,6 @@ meta = with stdenv.lib; {
     homepage = https://github.com/gnunn1/terminix;
     license = licenses.mpl20;
     platforms = platforms.linux;
-    maintainers = [ maintainers.gnunn1 ];
+    maintainers = [ maintainers.dyrnade ];
   };
 }
