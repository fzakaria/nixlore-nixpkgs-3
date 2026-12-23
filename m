From: "Rajveer Singh" <therajveersingh@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixbox-tui: enable structured attributes
Date: Wed, 23 Dec 2026 03:49:58 +0000
Message-ID: <606263.patch.16009a4184f6@nixpkgs.nixlore.dev>
In-Reply-To: <606263@nixpkgs.nixlore.dev>
References: <606263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606263/commits/16009a4184f6e79c587dea41c5e4ed8aaaf78f7f
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223034958.PePFlIhVOn8ZIYN3wS9KXZ5-Hj0at5lnMgaPfaX5Hoo@z>

---
 pkgs/by-name/ni/nixbox-tui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixbox-tui/package.nix b/pkgs/by-name/ni/nixbox-tui/package.nix
index 9f643b4056ef..54f473fcc54a 100644
--- a/pkgs/by-name/ni/nixbox-tui/package.nix
+++ b/pkgs/by-name/ni/nixbox-tui/package.nix
@@ -12,6 +12,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "nixbox-tui";
   version = "0.5.5";
 
