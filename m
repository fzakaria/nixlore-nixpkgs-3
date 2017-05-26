From: "Eric Bailey" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wakatime: fix hash per Travis
Date: Fri, 26 May 2017 18:23:00 +0000
Message-ID: <26133.patch.4fc069393328@nixpkgs.nixlore.dev>
In-Reply-To: <26133@nixpkgs.nixlore.dev>
References: <26133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26133/commits/4fc069393328dcc22d184afc2dc4e28e289c560a
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wakatime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/wakatime/default.nix b/pkgs/tools/misc/wakatime/default.nix
index 1c61d7d4f8eb..c83fcd4c2013 100644
--- a/pkgs/tools/misc/wakatime/default.nix
+++ b/pkgs/tools/misc/wakatime/default.nix
@@ -7,7 +7,7 @@ buildPythonApplication rec {
   version = "8.0.2";
 
   src = fetchFromGitHub {
-    sha256 = "0rbjnkzjvz8mgmy44064cz8sib3x5bdjh3ffjhg9r87blnlbmcv1";
+    sha256 = "005irdzdii5cpd0nj1pindfg2mi93qpsfp91yh9qyljsz676fv8c";
     rev = version;
     repo = "wakatime";
     owner = "wakatime";
