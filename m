From: "Johannes Frankenau" <johannes@frankenau.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxMainline: 1.15.1 -> 1.15.2
Date: Fri, 03 Aug 2018 22:27:55 +0000
Message-ID: <44431.patch.570f3bfcd005@nixpkgs.nixlore.dev>
In-Reply-To: <44431@nixpkgs.nixlore.dev>
References: <44431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44431/commits/570f3bfcd00575f714e156d9b9511c0c7488df5a
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 5afd73c88686..ecde2430f522 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix (args // {
-  version = "1.15.1";
-  sha256 = "0q2lkpnfqf74p22vrcldx0gcnss3is7rnp54fgpvhcpqsxc6h867";
+  version = "1.15.2";
+  sha256 = "145dcypq8dqc5as03iy1ycwifwynq9p4i8m56fn7g0myryp0kfpf";
 })
