From: "/u/leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube-dl: 2019.01.10 -> 2019.01.16
Date: Tue, 15 Jan 2019 22:29:05 +0000
Message-ID: <54011.patch.977fd3146340@nixpkgs.nixlore.dev>
In-Reply-To: <54011@nixpkgs.nixlore.dev>
References: <54011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54011/commits/977fd3146340b6086bfad1f78fd5800deb95de7b
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #54010
---
 pkgs/tools/misc/youtube-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
index 6d6d20f59659..54d50702dd83 100644
--- a/pkgs/tools/misc/youtube-dl/default.nix
+++ b/pkgs/tools/misc/youtube-dl/default.nix
@@ -19,11 +19,11 @@ buildPythonPackage rec {
   # The websites youtube-dl deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2019.01.10";
+  version = "2019.01.16";
 
   src = fetchurl {
     url = "https://yt-dl.org/downloads/${version}/${pname}-${version}.tar.gz";
-    sha256 = "07r1y06697vhbkbf8pix4cnybaqmlf1wb2df5glj2xv8nl6f51gd";
+    sha256 = "1dhbr5n0l6dgjp1620jp30kaizrzagacrj64gd9pwy1916kjm7si";
   };
 
   nativeBuildInputs = [ makeWrapper ];
