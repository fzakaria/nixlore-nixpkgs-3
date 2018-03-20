From: "John Ericson" <Ericson2314@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: Move comma for stylistic consistency
Date: Tue, 20 Mar 2018 19:38:23 +0000
Message-ID: <37484.patch.abf27609c6ff@nixpkgs.nixlore.dev>
In-Reply-To: <37484@nixpkgs.nixlore.dev>
References: <37484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37484/commits/abf27609c6ffd4d90932219a2c839679fbeb0da3
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 9cf9eb4db658..da7fc1bed34c 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -22,9 +22,9 @@
   # `*Platform`s.
   localSystem
 
-  # The system packages will ultimately be run on. Null if the two should be the
+, # The system packages will ultimately be run on. Null if the two should be the
   # same.
-, crossSystem ? null
+  crossSystem ? null
 
 , # Allow a configuration attribute set to be passed in as an argument.
   config ? {}
