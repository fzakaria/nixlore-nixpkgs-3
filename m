From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/tensorflow/default.nix
Date: Tue, 06 Aug 2019 16:37:15 +0000
Message-ID: <66219.patch.201967725fc2@nixpkgs.nixlore.dev>
In-Reply-To: <66219@nixpkgs.nixlore.dev>
References: <66219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66219/commits/201967725fc254bb76d335e5ad0d5b1180c12147
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/tensorflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 2fd604ab7057..4ccaac5fe9af 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -267,7 +267,7 @@ let
 
       # cudaSupport causes fetch of ncclArchive, resulting in different hashes
       sha256 = if cudaSupport then
-        "1dpfyagcx1p4vzfabsl9v5i75332vv2mhk90897i75k6ciq292qs"
+        "1jrf5m1daazwawgvlv0z21qyf1l5aa4l19bfh961pll325xrh76h"
       else
         "1wnhma450zh72raiq7ddd9lyq3a056cjqiy6i7y4sidiy09ncvcg";
     };
