From: "Shell Turner" <cam.turn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discount: Added shell as maintainer
Date: Fri, 10 Oct 2014 15:24:05 +0000
Message-ID: <4462.patch.0b649538b2ba@nixpkgs.nixlore.dev>
In-Reply-To: <4462@nixpkgs.nixlore.dev>
References: <4462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4462/commits/0b649538b2ba1fd12d01b553ba7521946c4bbe68
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                  | 1 +
 pkgs/tools/text/discount/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index aedec427ab4f..ae864a8a27a6 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -118,6 +118,7 @@
   rycee = "Robert Helgesson <robert@rycee.net>";
   sander = "Sander van der Burg <s.vanderburg@tudelft.nl>";
   sepi = "Raffael Mancini <raffael@mancini.lu>";
+  shell = "Shell Turner <cam.turn@gmail.com>";
   shlevy = "Shea Levy <shea@shealevy.com>";
   simons = "Peter Simons <simons@cryp.to>";
   skeidel = "Sven Keidel <svenkeidel@gmail.com>";
diff --git a/pkgs/tools/text/discount/default.nix b/pkgs/tools/text/discount/default.nix
index 7b902202a4cb..ff846ac0933d 100644
--- a/pkgs/tools/text/discount/default.nix
+++ b/pkgs/tools/text/discount/default.nix
@@ -14,5 +14,6 @@ stdenv.mkDerivation rec {
     description = "Implementation of Markdown markup language in C";
     homepage = "http://www.pell.portland.or.us/~orc/Code/discount/";
     license = licenses.bsd3;
+    maintainers = [ maintainers.shell ];
   };
 }
