From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] python 2.7.7 updates to deterministic builds.
Date: Tue, 15 Apr 2014 14:02:50 +0000
Message-ID: <2281.patch.90c307e205bf@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/90c307e205bf9e5e20845f81ab08afa813829c8b
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/2.7/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index d8ac3fb22019..fa530a01e388 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -91,7 +91,7 @@ let
         # It disables creation of windows installers and the lib2to3 which
         # can rewrite python2-programs to python3.
         rm $out/lib/python${majorVersion}/distutils/command/wininst-*.exe
-        rm $out/lib/python${majorVersion}/lib2to3/Grammar2.7.6.final.0.pickle
+        rm $out/lib/python${majorVersion}/lib2to3/Grammar2.7.7.final.0.pickle
       '';
 
     passthru = rec {
