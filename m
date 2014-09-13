From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] Remove missing attribute
Date: Sat, 13 Sep 2014 16:03:18 +0000
Message-ID: <4065.patch.c7a1944ad9e5@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065/commits/c7a1944ad9e5ddbb9f94f42c973a1683c41c9e3c
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f963f57b6230679c6194889a05fcb7741883af70)
---
 nixos/release-small.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 1f789a499aa5..cd3f70287a3a 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -56,7 +56,6 @@ in rec {
       apacheHttpd_2_2
       apacheHttpd_2_4
       emacs
-      gd
       mysql51
       mysql55
       nginx
