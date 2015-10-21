From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] nixUnstable: Update to 1.11pre4273_71039be
Date: Wed, 21 Oct 2015 14:31:27 +0000
Message-ID: <10514.patch.7a5cae0f12d2@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/7a5cae0f12d2acfa355bee95fe94893cf97a35dd
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index e76e2e811f5e..1d8c5d86b238 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -97,10 +97,10 @@ in rec {
    };
 
    nixUnstable = lib.lowPrio (common rec {
-     name = "nix-1.11pre4244_133a421";
+     name = "nix-1.11pre4273_71039be";
      src = fetchurl {
-       url = "http://hydra.nixos.org/build/26680779/download/4/${name}.tar.xz";
-       sha256 = "cb98e3e0791c3f5a508990e8ddba02ce7fe9282a9fe151c743206c1410cdfd93";
+       url = "http://hydra.nixos.org/build/27061065/download/4/${name}.tar.xz";
+       sha256 = "4a1bc541868c317708fc8b532e22f5ead8d9759eee6a2680719584841cf897af";
      };
    });
 
