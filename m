From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godef: remove unecessary subPackages attribute
Date: Thu, 29 Oct 2015 20:08:15 +0000
Message-ID: <10702.patch.ca788a092827@nixpkgs.nixlore.dev>
In-Reply-To: <10702@nixpkgs.nixlore.dev>
References: <10702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10702/commits/ca788a092827d71d3a00086782d51b727b071e34
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 55c8baac353d..40e434168813 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -3138,6 +3138,5 @@ let
     sha256 = "1wkvsz8nqwyp36wbm8vcw4449sfs46894nskrfj9qbsrjijvamyc";
     excludedPackages = "\\(go/printer/testdata\\)";
     buildInputs = [ ninefans ];
-    subPackages = [ "./" ];
   };
 }; in self
