From: "leenaars" <michiel.ml@nlnet.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] softhsm: init at 2.0.0
Date: Thu, 17 Dec 2015 22:43:51 +0000
Message-ID: <11797.patch.71204affde91@nixpkgs.nixlore.dev>
In-Reply-To: <11797@nixpkgs.nixlore.dev>
References: <11797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11797/commits/71204affde917f7a7982b5c76884d7dcbf8f756a
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ca05bd5563c..82a7948cd35f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3067,6 +3067,8 @@ let
   };
 
   snort = callPackage ../applications/networking/ids/snort { };
+  
+  softhsm = callPackage ../applications/security/softhsm { };
 
   solr = callPackage ../servers/search/solr { };
 
