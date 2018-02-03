From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] strings.nix: remove erroneous warning
Date: Sat, 03 Feb 2018 15:38:11 +0000
Message-ID: <34558.patch.a5f2593f8716@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/a5f2593f8716d8db0d261f60f84874446409231c
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 81b486225f87..fbd4957c9281 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -678,7 +678,6 @@ rec {
   * @brief Read a list of paths from `file', relative to the `rootPath'. Lines
      beginning with `#' are treated as comments and ignored. Whitespace
      is significant.
-  * @warning this function is not performant and should be avoided
   * @param string rootpath
   * @param string file
   * @code
