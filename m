From: "duck" <me@duck.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] docker-containers: missing syntax, whoops
Date: Sun, 16 Jun 2019 20:32:49 +0000
Message-ID: <63241.patch.5013c9f2a82b@nixpkgs.nixlore.dev>
In-Reply-To: <63241@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241/commits/5013c9f2a82b744c04bb21f869669c7a68c99d79
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index 0bd3146e5b9a..fe5d4e85702c 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -123,7 +123,7 @@ let
             <link xlink:href="https://docs.docker.com/engine/reference/run/#network-settings">
             Docker engine documentation</link>
           '';
-          example = "host"
+          example = "host";
         };
 
         ports = mkOption {
