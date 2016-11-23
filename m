From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] atlassian-jira: 6.4.14 -> 7.2.1
Date: Wed, 23 Nov 2016 17:17:06 +0000
Message-ID: <20659.patch.1c60c0beccca@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/1c60c0beccca1c28bb17da5bd69ba7ea5f964b91
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/jira.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
index 172033908a65..54db34731712 100644
--- a/pkgs/servers/atlassian/jira.nix
+++ b/pkgs/servers/atlassian/jira.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "atlassian-jira-${version}";
-  version = "6.4.14";
+  version = "7.2.1";
 
   src = fetchurl {
-    url = "https://downloads.atlassian.com/software/jira/downloads/${name}.tar.gz";
-    sha256 = "09a425hs5fn9riilhnp9bljdviky2hnc3fizvhj3ym2yi9niga3p";
+    url = "https://downloads.atlassian.com/software/jira/downloads/atlassian-jira-software-${version}.tar.gz";
+    sha256 = "1cwc5crsfm99kv8kch0nsir6nx37hjn8zlblvwdzpdvc7qfrs9qn";
   };
 
   phases = [ "unpackPhase" "buildPhase" "installPhase" "fixupPhase" ];
