From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: 0.0.1796976049-g67bbf6 -> 0.0.1797912038-g99059a
Date: Tue, 22 Dec 2026 07:59:16 +0000
Message-ID: <605897.patch.f7fb9a6f0519@nixpkgs.nixlore.dev>
In-Reply-To: <605897@nixpkgs.nixlore.dev>
References: <605897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605897/commits/f7fb9a6f0519362364284d32402231debd3f788f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222075916.wOvj6ZQgG9_henBgLDUkeXb3E0eAdpFjJoXms-iGxFM@z>

---
 pkgs/by-name/am/amp-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 0723c4e3fec4..7ef8f5467d15 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1796976049-g67bbf6";
+  version = "0.0.1797912038-g99059a";
 
   src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
 
@@ -77,9 +77,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         url = "https://static.ampcode.com/cli/${finalAttrs.version}/amp-${platform}.gz";
         hash =
           {
-            x86_64-linux = "sha256-pm1grACU+gP0ggVSDg3k/psm+CescvUfJYMP43OIJ/4=";
-            aarch64-linux = "sha256-gYy0xBCQYbkNG1aiaSbngvea05H8VWppsto/bnjyxc0=";
-            aarch64-darwin = "sha256-WlZRfda412p+pWolLEH18Wn7M0rvDcbiLubEMvlBXLc=";
+            x86_64-linux = "sha256-Box7BaxQeuJtDgCqzLgVfgz8pNJ4it17Y4OaMqBpDQE=";
+            aarch64-linux = "sha256-sIQwNJHg05g/fiBUCIEAkmp2A1xyhOyQJwNqbMuHxTA=";
+            aarch64-darwin = "sha256-JWZSZJX1qs+J419nuE52PnKEVOnkvI1jL8xwJpds0VA=";
           }
           .${system'};
       }
