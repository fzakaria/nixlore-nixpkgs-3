From: "Florent Becker" <florent.becker@univ-orleans.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] let us see if monotone-viz is installable again
Date: Wed, 08 Oct 2014 13:52:34 +0000
Message-ID: <4424.patch.55eef5e7c128@nixpkgs.nixlore.dev>
In-Reply-To: <4424@nixpkgs.nixlore.dev>
References: <4424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4424/commits/55eef5e7c128292ca6022ddd56c0f5b739a9aecf
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/monotone-viz/mtn-head.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/monotone-viz/mtn-head.nix b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
index db6e3bb4aa8c..8135c62b715b 100644
--- a/pkgs/applications/version-management/monotone-viz/mtn-head.nix
+++ b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
@@ -30,6 +30,6 @@ rec {
     inherit srcDrv;
   };
 
-  broken = true ; # source repository unreachable (201410)
+  broken = false ; # source repository unreachable (201410)
 }
 
