From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainer is now jpbernardy
Date: Fri, 05 May 2017 14:59:33 +0000
Message-ID: <25535.patch.e496841aba25@nixpkgs.nixlore.dev>
In-Reply-To: <25535@nixpkgs.nixlore.dev>
References: <25535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25535/commits/e496841aba2562c64891b73a2cb95c8d0b87a77c
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index ba541c7687b6..8946877eb142 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -122,6 +122,7 @@ buildPythonPackage rec {
     description = "TensorFlow helps the tensors flow";
     homepage = http://tensorflow.org;
     license = licenses.asl20;
+    maintainers = with maintainers; [ jpbernardy ];
     platforms = with platforms; if cudaSupport then linux else linux ++ darwin;
   };
 }
