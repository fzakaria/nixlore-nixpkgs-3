From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] podman: 0.12.1.2 -> 1.0.0
Date: Thu, 06 Dec 2018 17:03:27 +0000
Message-ID: <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
In-Reply-To: <51627@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627/commits/de5fd9e6110489722e8667664dce9fdc17331866
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/applications/virtualization/podman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 9a6fec47266e..753fada5e7d3 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -4,13 +4,13 @@
 
 buildGoPackage rec {
   name = "podman-${version}";
-  version = "0.12.1.2";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "libpod";
     rev = "v${version}";
-    sha256 = "1gz7vci273bgrihrxbks2zxlb2lsmlj3lisw7s3d54ci0zr7avv3";
+    sha256 = "1py6vbmpm25j1gb51dn973pckvgjl9q63y9qyzszvc3q3wsxsqhw";
   };
 
   goPackagePath = "github.com/containers/libpod";
