From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] net-snmp: pin to OpenSSL 1.0.x
Date: Mon, 22 Jan 2018 08:25:05 +0000
Message-ID: <34134.patch.34ca8b13f263@nixpkgs.nixlore.dev>
In-Reply-To: <34134@nixpkgs.nixlore.dev>
References: <34134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34134/commits/34ca8b13f263fb65350f231ee5786b6ff0f992a1
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5e343ea6766..10c80be4b18b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12209,6 +12209,7 @@ with pkgs;
     # https://sourceforge.net/p/net-snmp/bugs/2712/
     # remove after net-snmp > 5.7.3
     perl = perl522;
+    openssl = openssl_1_0_2;
   };
 
   newrelic-sysmond = callPackage ../servers/monitoring/newrelic-sysmond { };
