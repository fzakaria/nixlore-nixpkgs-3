From: "aaron levin" <vilevin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] More concise description
Date: Tue, 14 Oct 2014 21:59:34 +0000
Message-ID: <4528.patch.f3efebc37771@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528/commits/f3efebc37771aeed16a5b7311b70432f291aa5ee
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/google-cloud-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/google-cloud-sdk/default.nix b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
index bf0b1161efb4..c79d0a417f72 100644
--- a/pkgs/tools/virtualization/google-cloud-sdk/default.nix
+++ b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = https://cloud.google.com/sdk/;
-    description = "Google Cloud SDK contains tools and libraries that enable you to easily create and manage resources on Google Cloud Platform, including App Engine, Compute Engine, Cloud Storage, BigQuery, Cloud SQL, and Cloud DNS.";
+    description = "Tools and development libraries for managing Google Cloud Platform resources.";
     license = stdenv.lib.licenses.asl20;
   };
 }
