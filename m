From: "Guillaume Bouchard" <guillaume.bouchard@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37: 3.7.6 to 3.7.7
Date: Sun, 15 Mar 2020 21:46:25 +0000
Message-ID: <82684.patch.c9afc3d3a480@nixpkgs.nixlore.dev>
In-Reply-To: <82684@nixpkgs.nixlore.dev>
References: <82684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82684/commits/c9afc3d3a48099e6526894b3018f38039bd332fb
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index b4326235c4e7..6b4d910e49ea 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -92,10 +92,10 @@ in {
     sourceVersion = {
       major = "3";
       minor = "7";
-      patch = "6";
+      patch = "7";
       suffix = "";
     };
-    sha256 = "0gskry19ylw91p38pdq36qcgk6h3x5i4ia0ik977kw2943kwr8jm";
+    sha256 = "0di1y2cna823qgk6sd2lvpjdm3g2qikdd50i2bjd330dpzqsk806";
     inherit (darwin) configd;
     inherit passthruFun;
   };
