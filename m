From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tack: adopt by manic-systems team
Date: Thu, 31 Dec 2026 15:01:21 +0000
Message-ID: <609856.patch.981e1274cc59@nixpkgs.nixlore.dev>
In-Reply-To: <609856@nixpkgs.nixlore.dev>
References: <609856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609856/commits/981e1274cc590125310cb8546cd2f4de24cf2f67
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231150121.ALu783fn2DYjspDfUYVr44TJUn3aX43op4ARZNUjetY@z>

---
 nixos/modules/programs/tack.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/tack.nix b/nixos/modules/programs/tack.nix
index 6b39c72bda4e..54cd1dda7cd8 100644
--- a/nixos/modules/programs/tack.nix
+++ b/nixos/modules/programs/tack.nix
@@ -23,4 +23,8 @@ in
       TACK_NIX_CONF_TOKENS = "1";
     };
   };
+
+  meta = {
+    teams = [ lib.teams.manic-systems ];
+  };
 }
