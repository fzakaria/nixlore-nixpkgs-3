From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] Eelco isn't the maintainer here.
Date: Mon, 09 May 2016 09:36:50 +0000
Message-ID: <15317.patch.41580a5da6c4@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/41580a5da6c41b4aa2e2498fbc6b609deaa17d5d
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-flyingcircus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-flyingcircus.nix b/nixos/release-flyingcircus.nix
index 3823e4b86976..b6304e831566 100644
--- a/nixos/release-flyingcircus.nix
+++ b/nixos/release-flyingcircus.nix
@@ -158,7 +158,7 @@ in rec {
     name = "nixos-${nixos.channel.version}";
     meta = {
       description = "Release-critical builds for the NixOS channel";
-      maintainers = [ lib.maintainers.eelco ];
+      maintainers = [ lib.maintainers.theuni ];
     };
     constituents =
       let all = x: map (system: x.${system}) supportedSystems; in
