From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebox: enable structuredAttrs
Date: Tue, 22 Dec 2026 02:34:06 +0000
Message-ID: <605821.patch.e11f2c0c5e93@nixpkgs.nixlore.dev>
In-Reply-To: <605821@nixpkgs.nixlore.dev>
References: <605821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605821/commits/e11f2c0c5e93259de52bfefcd84c3ebf8520b4e0
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index ae0071014543..eee3312b5de2 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -94,6 +94,8 @@ buildGoModule {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     mainProgram = "api";
     homepage = "https://homebox.software/";
