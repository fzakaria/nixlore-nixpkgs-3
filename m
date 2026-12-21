From: "TyceHerrman" <22066434+TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxker: 0.13.4 -> 0.14.0
Date: Mon, 21 Dec 2026 20:57:22 +0000
Message-ID: <605710.patch.39396c78d264@nixpkgs.nixlore.dev>
In-Reply-To: <605710@nixpkgs.nixlore.dev>
References: <605710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605710/commits/39396c78d264f8cb38915a29c692461446484aff
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mrjackwills/oxker/releases/tag/v0.14.0
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ox/oxker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxker/package.nix b/pkgs/by-name/ox/oxker/package.nix
index cf4a56fe585f..b3caf321f9f8 100644
--- a/pkgs/by-name/ox/oxker/package.nix
+++ b/pkgs/by-name/ox/oxker/package.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxker";
-  version = "0.13.4";
+  version = "0.14.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-W2swVJd/rygvt/q3YqqI1bVMmuitre4k9Zwl9JYZZbs=";
+    hash = "sha256-VcsCqINQHpQq3SrclGFEADTePTxNkHhDWsnHCakX9GY=";
   };
 
-  cargoHash = "sha256-pJAnR0P5/vA9HbljbC3XhQbpiSeq3oBDCCaMuwfzLZ4=";
+  cargoHash = "sha256-CY4FykXhWWlo2zeYFnrxmvL6wcl3tT2p0zP/x+Rjs4A=";
 
   # See https://github.com/mrjackwills/oxker/issues/73
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
