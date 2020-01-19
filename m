From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Remove incorrect metadata.
Date: Sun, 19 Jan 2020 07:52:20 +0000
Message-ID: <78008.patch.15961f8f1075@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008/commits/15961f8f107509e81b32fb8c1424caed708c9855
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index c9c34ee845df..4a4bae268582 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
     description = "A mesh VPN that makes it easy to connect your devices, wherever they are";
     license = licenses.unfree;
     platforms = platforms.linux;
-    architectures = [ "amd64" ];
     maintainers = with maintainers; [ danderson ];
   };
 }
