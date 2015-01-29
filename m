From: "Edward O'Callaghan" <eocallaghan@alterapraxis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ircdHybrid: update from 7.2.3 to 8.2.2
Date: Thu, 29 Jan 2015 12:55:40 +0000
Message-ID: <6057.patch.ae93c31ddeee@nixpkgs.nixlore.dev>
In-Reply-To: <6057@nixpkgs.nixlore.dev>
References: <6057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6057/commits/ae93c31ddeee89a860bf1b4fea1f50ff7713b179
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially fixes CVE-2013-0238.

Signed-off-by: Edward O'Callaghan <eocallaghan@alterapraxis.com>
---
 pkgs/servers/irc/ircd-hybrid/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/irc/ircd-hybrid/default.nix b/pkgs/servers/irc/ircd-hybrid/default.nix
index f27bb009a434..512cee4b016c 100644
--- a/pkgs/servers/irc/ircd-hybrid/default.nix
+++ b/pkgs/servers/irc/ircd-hybrid/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, openssl, zlib }:
 
 stdenv.mkDerivation {
-  name = "ircd-hybrid-7.2.3";
+  name = "ircd-hybrid-8.2.2";
 
   src = fetchurl {
-    url = mirror://sourceforge/ircd-hybrid/ircd-hybrid-7.2.3.tgz;
-    sha256 = "0w28w10vx3j2s6h2p0qx2p08gafyad7ddxa4f8i94vmx193l7w37";
+    url = mirror://sourceforge/ircd-hybrid/ircd-hybrid-8.2.2.tgz;
+    sha256 = "0k9w2mxgi03cpnmagshcr5v6qjgnmyidf966b50dd6yn1fgqcibm";
   };
 
   buildInputs = [ openssl zlib ];
