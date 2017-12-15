From: "Thomas Pham" <thomas.pham@ithings.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: coreos/terraform-provider-ct: init at 0.2.0
Date: Fri, 15 Dec 2017 10:51:36 +0000
Message-ID: <32707.patch.7db69ba635c8@nixpkgs.nixlore.dev>
In-Reply-To: <32707@nixpkgs.nixlore.dev>
References: <32707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32707/commits/7db69ba635c8222cedc43ee6791563553b01e90b
X-GitHub-Login: thpham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform/providers/data.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform/providers/data.nix b/pkgs/applications/networking/cluster/terraform/providers/data.nix
index 675e3f768ebf..2dcb2ad84fa8 100644
--- a/pkgs/applications/networking/cluster/terraform/providers/data.nix
+++ b/pkgs/applications/networking/cluster/terraform/providers/data.nix
@@ -112,6 +112,13 @@
       version = "1.0.0";
       sha256  = "1008lrvdqn3kk8gwvq094nwknh00b429jmwi0hq4brick7vyvbvz";
     };
+  ct =
+    {
+      owner   = "coreos";
+      repo    = "terraform-provider-ct";
+      version = "0.2.0";
+      sha256  = "147vp5vvp7g0h6z34j7xmj3dvi59ksxhknggab89cf6p1rza4ywq";
+    };
   datadog =
     {
       owner   = "terraform-providers";
