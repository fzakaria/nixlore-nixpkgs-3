From: "Bryan Richter" <b@chreekat.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Be more specific with description reference
Date: Thu, 07 Mar 2019 14:25:04 +0000
Message-ID: <57025.patch.bfdf02c060e6@nixpkgs.nixlore.dev>
In-Reply-To: <57025@nixpkgs.nixlore.dev>
References: <57025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57025/commits/bfdf02c060e63c27eb78c7f538adc9567f3de62a
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhocon/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyhocon/default.nix b/pkgs/development/python-modules/pyhocon/default.nix
index 6add16dda8fc..ac4af42851cd 100644
--- a/pkgs/development/python-modules/pyhocon/default.nix
+++ b/pkgs/development/python-modules/pyhocon/default.nix
@@ -28,7 +28,9 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = https://github.com/chimpler/pyhocon/;
     description = "HOCON parser for Python";
-    # Long description copied from <GitHub>/setup.py on 2019-03-06.
+    # Long description copied from
+    # https://github.com/chimpler/pyhocon/blob/55a9ea3ebeeac5764bdebebfbeacbf099f64db26/setup.py
+    # (the tip of master as of 2019-03-24).
     longDescription = ''
       A HOCON parser for Python. It additionally provides a tool
       (pyhocon) to convert any HOCON content into json, yaml and properties
