From: "Andrey Pavlov" <couchemar@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hub: 2.2.2 -> 2.2.3
Date: Fri, 06 May 2016 07:55:48 +0000
Message-ID: <15260.patch.f5668437ab50@nixpkgs.nixlore.dev>
In-Reply-To: <15260@nixpkgs.nixlore.dev>
References: <15260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15260/commits/f5668437ab50a24d51f14dafebda243d7098cdc7
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/hub/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
index af08aac066dd..551843d68e58 100644
--- a/pkgs/applications/version-management/git-and-tools/hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hub/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "hub-${version}";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchgit {
     url = https://github.com/github/hub.git;
     rev = "refs/tags/v${version}";
-    sha256 = "147rsh8zkqv6iqx3q7wzszfqlv65qj3hm3264ma042g7naf8hkwr";
+    sha256 = "0iwpy50jvb8w3nn6q857j9c3k7bp17azj8yc5brh04dpkyfysm02";
   };
 
 
