From: "David McKay" <rawkode@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] terraform_0_12: 0.12.5 -> 0.12.6 (#65729)
Date: Mon, 12 Aug 2019 14:21:42 +0000
Message-ID: <66530.patch.daa5329c169c@nixpkgs.nixlore.dev>
In-Reply-To: <66530@nixpkgs.nixlore.dev>
References: <66530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66530/commits/daa5329c169c18e3113f0314667bff8a2d43a682
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed5ed93422de9243bf4642b241d755db43eaf279)
---
 pkgs/applications/networking/cluster/terraform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 815a433a5ab4..112c7806ea44 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -97,8 +97,8 @@ in rec {
   terraform_0_11-full = terraform_0_11.full;
 
   terraform_0_12 = pluggable (generic {
-    version = "0.12.5";
-    sha256 = "0p064rhaanwx4szs8hv6mdqad8d2bgfd94h2la11j58xbsxc7hap";
+    version = "0.12.6";
+    sha256 = "0vxvciv4amblxx50wivlm60fyj1ardfgdpj3l8cj9fhi79b3khxl";
     patches = [ ./provider-path.patch ];
     passthru = { inherit plugins; };
   });
