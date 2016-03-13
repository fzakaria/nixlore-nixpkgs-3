From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] pythonPackages.pandas: 0.17.1 -> 0.18.0
Date: Sun, 13 Mar 2016 00:07:29 +0000
Message-ID: <13870.patch.700c8dc6d04e@nixpkgs.nixlore.dev>
In-Reply-To: <13870@nixpkgs.nixlore.dev>
References: <13870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13870/commits/700c8dc6d04e84a159c70d5a4535befb2ce46fd9
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdb170b71168..fd582bae3475 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14570,6 +14570,8 @@ in modules // {
     };
   };
 
+  pandas = self.pandas_18;
+
   pandas_17 = let
     inherit (pkgs.stdenv.lib) optional optionalString;
     inherit (pkgs.stdenv) isDarwin;
