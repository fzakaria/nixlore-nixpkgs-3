From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seabird: enable structuredAttrs
Date: Tue, 22 Dec 2026 22:02:17 +0000
Message-ID: <606167.patch.ab16b0788b11@nixpkgs.nixlore.dev>
In-Reply-To: <606167@nixpkgs.nixlore.dev>
References: <606167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606167/commits/ab16b0788b115fd68699f25391e2214969ab74c7
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seabird/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/seabird/package.nix b/pkgs/by-name/se/seabird/package.nix
index 7fb8b16b1968..f7201889049f 100644
--- a/pkgs/by-name/se/seabird/package.nix
+++ b/pkgs/by-name/se/seabird/package.nix
@@ -62,6 +62,8 @@ buildGoModule (finalAttrs: {
 
   desktopItems = [ "dev.skynomads.Seabird.desktop" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Native Kubernetes desktop client";
     homepage = "https://getseabird.github.io";
