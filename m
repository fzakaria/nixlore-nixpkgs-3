From: "neeasade" <nathanisom27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colort: add maintainer
Date: Sun, 19 Mar 2017 19:41:10 +0000
Message-ID: <24073.patch.a4e736e2d1ca@nixpkgs.nixlore.dev>
In-Reply-To: <24073@nixpkgs.nixlore.dev>
References: <24073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24073/commits/a4e736e2d1ca9c1bd5a0c6bea43f9e872548a4dd
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/colort/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/colort/default.nix b/pkgs/applications/misc/colort/default.nix
index a9e7e57fc8df..554c7d8c78bb 100644
--- a/pkgs/applications/misc/colort/default.nix
+++ b/pkgs/applications/misc/colort/default.nix
@@ -17,5 +17,6 @@ stdenv.mkDerivation {
     homepage = https://github.com/neeasade/colort;
     license = licenses.mit;
     platforms = platforms.all;
+    maintainers = [ maintainers.neeasade ];
   };
 }
