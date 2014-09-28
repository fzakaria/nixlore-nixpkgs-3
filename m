From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nsd: add hrdinka to maintainers
Date: Sun, 28 Sep 2014 12:48:53 +0000
Message-ID: <4303.patch.29b425862225@nixpkgs.nixlore.dev>
In-Reply-To: <4303@nixpkgs.nixlore.dev>
References: <4303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4303/commits/29b425862225715b9b8ea6a9a43807affa4ee669
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/nsd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
index f5cf9544b9b4..36f57769169c 100644
--- a/pkgs/servers/dns/nsd/default.nix
+++ b/pkgs/servers/dns/nsd/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
     description = "Authoritative only, high performance, simple and open source name server.";
     license = "BSD";
     homepage = http://www.nlnetlabs.nl;
+    maintainers = with stdenv.lib.maintainers; [ hrdinka ];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
