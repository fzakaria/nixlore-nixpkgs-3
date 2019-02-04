From: "Ben Iofel" <ben@flow.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hub: update to 2.8.4
Date: Mon, 04 Feb 2019 16:02:57 +0000
Message-ID: <55211.patch.a82058f4adf6@nixpkgs.nixlore.dev>
In-Reply-To: <55211@nixpkgs.nixlore.dev>
References: <55211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55211/commits/a82058f4adf68ea5dbc044efef6a03bbc40496ae
X-GitHub-Login: benwaffle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/hub/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
index c6e62265b95b..16308666daf9 100644
--- a/pkgs/applications/version-management/git-and-tools/hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hub/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "hub-${version}";
-  version = "2.7.0";
+  version = "2.8.4";
 
   goPackagePath = "github.com/github/hub";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner = "github";
     repo = "hub";
     rev = "v${version}";
-    sha256 = "1p90m1xp3jahs5y0lp0qfmfa7wqn7gxyygn7x45a6cbf2zzlb86l";
+    sha256 = "0fn87ngisbpl40r8jmpaa9c4bhx06mqrn80zsv597kvrm3vd4gki";
   };
 
   nativeBuildInputs = [ groff ronn utillinux ];
