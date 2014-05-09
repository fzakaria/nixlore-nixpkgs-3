From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: Fix typo
Date: Fri, 09 May 2014 15:26:43 +0000
Message-ID: <2591.patch.134c9844a188@nixpkgs.nixlore.dev>
In-Reply-To: <2591@nixpkgs.nixlore.dev>
References: <2591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2591/commits/134c9844a1887938f6fa257b4111ead667da5165
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index f34640901bbe..c74131a9e607 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -64,7 +64,7 @@ in
 , recursiveHash ? false
 
 , # Shell code executed after the file has been fetched
-  # succesfully. This can do things like check or transform the file.
+  # successfully. This can do things like check or transform the file.
   postFetch ? ""
 
 , # Whether to download to a temporary path rather than $out. Useful
