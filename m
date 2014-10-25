From: "Raffael Mancini" <raffael@mancini.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixed typo
Date: Sat, 25 Oct 2014 15:08:33 +0000
Message-ID: <4660.patch.f18ede23bff3@nixpkgs.nixlore.dev>
In-Reply-To: <4660@nixpkgs.nixlore.dev>
References: <4660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4660/commits/f18ede23bff3e94b153cb1b0a0cbdd23b2146402
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45721731d37b..790015af2e63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1075,7 +1075,7 @@ let
         A 2D game physics library for Python under
         the very liberal zlib license
       '';
-      license = license.zlib;
+      license = licenses.zlib;
       platforms = platforms.all;
       maintainers = [ maintainers.sepi ];
     };
