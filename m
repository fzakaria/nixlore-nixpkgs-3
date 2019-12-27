From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emplace: 0.2.8 -> 0.2.9
Date: Fri, 27 Dec 2019 17:07:01 +0000
Message-ID: <76581.patch.a88ad83aca07@nixpkgs.nixlore.dev>
In-Reply-To: <76581@nixpkgs.nixlore.dev>
References: <76581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76581/commits/a88ad83aca0748132ae3639bd6a039016637412d
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/emplace/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/emplace/default.nix b/pkgs/tools/package-management/emplace/default.nix
index 678293308449..1c6268c62c1f 100644
--- a/pkgs/tools/package-management/emplace/default.nix
+++ b/pkgs/tools/package-management/emplace/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "emplace";
-  version = "0.2.8";
+  version = "0.2.9";
 
   src = fetchFromGitHub {
     owner = "tversteeg";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0s04hi0i1ssg9dp75f9qdglnvqmh0cxmbk8nnhd4w45v9m5sadph";
+    sha256 = "01snlgpqa5khnnkv8idm6xdwr42pqg3bqp92vvggqxn17n3fd8kn";
   };
 
-  cargoSha256 = "10y7lpgj9mxrh3rmc15km4rfzspwdjr8dcdh0747rjn6dcpfhcdq";
+  cargoSha256 = "0q7y9wa7fi0j71mxlcfxfijpccjfyazp5ipsnaj28r9mj1c6lkis";
 
   meta = with lib; {
     description = "Mirror installed software on multiple machines";
