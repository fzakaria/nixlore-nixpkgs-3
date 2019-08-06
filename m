From: "Matthieu Coudron" <coudron@iij.ad.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use pname
Date: Tue, 06 Aug 2019 09:18:58 +0000
Message-ID: <66182.patch.6b93ebb645f7@nixpkgs.nixlore.dev>
In-Reply-To: <66182@nixpkgs.nixlore.dev>
References: <66182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66182/commits/6b93ebb645f74e2fb1ba3d35fa4fa69185c07d7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please squash
---
 pkgs/applications/misc/vifm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/vifm/default.nix b/pkgs/applications/misc/vifm/default.nix
index 9bc83d5508e6..81563254abd7 100644
--- a/pkgs/applications/misc/vifm/default.nix
+++ b/pkgs/applications/misc/vifm/default.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "vifm-${version}";
+  pname = "vifm";
   version = "0.10.1";
 
   src = fetchurl {
