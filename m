From: =?utf-8?q?Eduardo_Quir=C3=B3s?= <39096810+equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 14 Dec 2019 08:06:30 +0000
Message-ID: <75643.patch.9496d086b87e@nixpkgs.nixlore.dev>
In-Reply-To: <75643@nixpkgs.nixlore.dev>
References: <75643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75643/commits/9496d086b87efff7e54334e75a482ddd0f59efad
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: markuskowa <markus.kowalewski@gmail.com>
---
 pkgs/tools/misc/pfetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pfetch/default.nix b/pkgs/tools/misc/pfetch/default.nix
index 4aadb068d923..491844f26b75 100644
--- a/pkgs/tools/misc/pfetch/default.nix
+++ b/pkgs/tools/misc/pfetch/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "A pretty system information tool written in POSIX sh.";
+    description = "A pretty system information tool written in POSIX sh";
     homepage = https://github.com/dylanaraps/pfetch;
     license = licenses.mit;
     platforms = platforms.all;
