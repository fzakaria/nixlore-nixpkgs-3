From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thokr: 0.7.0 -> 0.7.1
Date: Thu, 17 Dec 2026 19:03:38 +0000
Message-ID: <603889.patch.8d3a4293b01e@nixpkgs.nixlore.dev>
In-Reply-To: <603889@nixpkgs.nixlore.dev>
References: <603889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603889/commits/8d3a4293b01e758a78a55ca4e2b9df2d1722a281
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thokr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thokr/package.nix b/pkgs/by-name/th/thokr/package.nix
index 381835ee2f0b..4ab0006ead2c 100644
--- a/pkgs/by-name/th/thokr/package.nix
+++ b/pkgs/by-name/th/thokr/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "thokr";
-  version = "0.7.0";
+  version = "0.7.1";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jrnxf";
     repo = "thokr";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ouirz8ogB15iDY3O1KpRo8HA1p/OQsT9UvZjfq2Soc0=";
+    sha256 = "sha256-lNJRNiGhm/n7HPo5HnnXB8TB4pF0yeK2fp0ifxsEA88=";
   };
 
-  cargoHash = "sha256-23e/YGz/If3zWnp925Ys3dnGYHJBQfdWKTbzCjVJa4E=";
+  cargoHash = "sha256-hNuu54Om0/wszM8VIjwxLHc+SbgJ0tKLcNB+7kpOSUc=";
 
   meta = {
     description = "Typing tui with visualized results and historical logging";
