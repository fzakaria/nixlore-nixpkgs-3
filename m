From: "Florent Becker" <florent.becker@univ-orleans.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mark monotone-viz as broken
Date: Wed, 08 Oct 2014 13:52:33 +0000
Message-ID: <4424.patch.43e629547a93@nixpkgs.nixlore.dev>
In-Reply-To: <4424@nixpkgs.nixlore.dev>
References: <4424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4424/commits/43e629547a93bae7fd371fb2ec467f6254b002a9
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/monotone-viz/mtn-head.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/monotone-viz/mtn-head.nix b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
index b9a2daade5b5..db6e3bb4aa8c 100644
--- a/pkgs/applications/version-management/monotone-viz/mtn-head.nix
+++ b/pkgs/applications/version-management/monotone-viz/mtn-head.nix
@@ -29,5 +29,7 @@ rec {
   passthru = {
     inherit srcDrv;
   };
+
+  broken = true ; # source repository unreachable (201410)
 }
 
