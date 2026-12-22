From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pureref: 2.1.3 -> 2.1.6
Date: Tue, 22 Dec 2026 08:25:06 +0000
Message-ID: <605909.patch.a73f91ab0632@nixpkgs.nixlore.dev>
In-Reply-To: <605909@nixpkgs.nixlore.dev>
References: <605909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605909/commits/a73f91ab0632c127b4b08cf2121ebdc62add0959
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pureref/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pureref/package.nix b/pkgs/by-name/pu/pureref/package.nix
index 2546855ac010..a53c92b6b9c6 100644
--- a/pkgs/by-name/pu/pureref/package.nix
+++ b/pkgs/by-name/pu/pureref/package.nix
@@ -11,7 +11,7 @@
 }:
 let
   pname = "pureref";
-  version = "2.1.3";
+  version = "2.1.6";
   homepage = "https://www.pureref.com";
 
   kindCurl = ''curl -s -A "nixpkgs/Please contact maintainers if there is an issue"'';
@@ -27,7 +27,7 @@ let
           gnugrep
           cacert
         ];
-        outputHash = "sha256-N5iyT/WFOFBZdfjHX6lZD2EqiOmTdYQEf2YIlN2o7/M=";
+        outputHash = "sha256-KV/QougrdvdPloulhzmkchPtMPOvkuiwvob3vQDX/4Y=";
         outputHashMode = "flat";
       }
       ''
