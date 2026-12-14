From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biscuit-cli: 0.6.0 -> 0.7.0
Date: Mon, 14 Dec 2026 06:37:33 +0000
Message-ID: <602216.patch.a75d2d295509@nixpkgs.nixlore.dev>
In-Reply-To: <602216@nixpkgs.nixlore.dev>
References: <602216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602216/commits/a75d2d295509c1598e82c2f8c30e33ca74d047f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214063733.qifiy01DO3YHotLi20bychDjBpcFWIK9XpsvlzrF2-M@z>

---
 pkgs/by-name/bi/biscuit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biscuit-cli/package.nix b/pkgs/by-name/bi/biscuit-cli/package.nix
index f348b027fff4..9cd14ec6be4e 100644
--- a/pkgs/by-name/bi/biscuit-cli/package.nix
+++ b/pkgs/by-name/bi/biscuit-cli/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biscuit-cli";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "eclipse-biscuit";
     repo = "biscuit-cli";
     tag = finalAttrs.version;
-    sha256 = "sha256-s4Y4MhM79Z+4VxB03+56OqRQJaSHj2VQEJcL6CsT+2k=";
+    sha256 = "sha256-VDUHUnQ+rgyW0c27viYXPfEj5c2YTeI05kjdwMgEOXM=";
   };
 
-  cargoHash = "sha256-OG8/9CxOTCYXwyavdaXvak8GbCOMvelcsSJVkEgdMdI=";
+  cargoHash = "sha256-NbG5TtEIJ/g5XTuXcB57GifjiGgvxLsnI9xn8DwQlo0=";
 
   passthru = {
     updateScript = nix-update-script { };
