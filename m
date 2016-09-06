From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] honcho: md5->sha256
Date: Tue, 06 Sep 2016 00:51:30 +0000
Message-ID: <18347.patch.c7a5edcb7c07@nixpkgs.nixlore.dev>
In-Reply-To: <18347@nixpkgs.nixlore.dev>
References: <18347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18347/commits/c7a5edcb7c071d5f06f383ed241fcf750a776767
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/honcho/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/honcho/default.nix b/pkgs/tools/system/honcho/default.nix
index 5aca54ad9182..566d9e168ec9 100644
--- a/pkgs/tools/system/honcho/default.nix
+++ b/pkgs/tools/system/honcho/default.nix
@@ -7,7 +7,7 @@ let honcho = buildPythonApplication rec {
 
   src = fetchzip {
     url = "https://github.com/nickstenning/honcho/archive/v${version}.tar.gz";
-    md5 = "f5e6a7f6c1d0c167d410d7f601b4407e";
+    sha256 = "1ishyzvq19hdln2nn3bjlk0kwfqsbddpypp28n88jp3px6832w02";
   };
 
   buildInputs = with pythonPackages; [ nose mock jinja2 ];
