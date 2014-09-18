From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] typo
Date: Thu, 18 Sep 2014 09:22:50 +0000
Message-ID: <4140.patch.0d3b757f7913@nixpkgs.nixlore.dev>
In-Reply-To: <4140@nixpkgs.nixlore.dev>
References: <4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4140/commits/0d3b757f7913bb0d2ea6e3afe9222ad666aee19f
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcouchbase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
index 470745e3ceb6..e9ee14867ba5 100644
--- a/pkgs/development/libraries/libcouchbase/default.nix
+++ b/pkgs/development/libraries/libcouchbase/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchGithubgit
+{ stdenv, fetchgit
 , autoconf, automake, libtool, pkgconfig, perl, git
 , libevent, openssl
 }:
