From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] build-support/vm: Add "kernel" to the list of common fedora packages.
Date: Thu, 18 Apr 2013 17:05:14 +0000
Message-ID: <470.patch.d1c54da4d298@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/d1c54da4d2987edab10e094fffb6897632733aa4
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index a8f4b12c4226..16c0fd87878c 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1578,6 +1578,7 @@ rec {
     "rpm-build"
     "tar"
     "unzip"
+    "kernel"
   ];
 
 
