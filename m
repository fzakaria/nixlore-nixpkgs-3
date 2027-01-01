From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.custom-brand-icons: 2026.12.2 -> 2027.01.0
Date: Fri, 01 Jan 2027 14:45:02 +0000
Message-ID: <610176.patch.6968abb01e86@nixpkgs.nixlore.dev>
In-Reply-To: <610176@nixpkgs.nixlore.dev>
References: <610176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610176/commits/6968abb01e8630890d73d12076c2ea77b25cfadb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/custom-brand-icons/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
index 556cb7cd96fa..0f17fa72d81d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-brand-icons/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "custom-brand-icons";
-  version = "2026.12.2";
+  version = "2027.01.0";
 
   src = fetchFromGitHub {
     owner = "elax46";
     repo = "custom-brand-icons";
     tag = finalAttrs.version;
-    hash = "sha256-h2hF+hsgKYXB7YDm//p53sK0MYirYmtbtEnHvMY1Cuo=";
+    hash = "sha256-OhbAc7UpOjdeZU2zxPf875MgBVdnSDfZB3I8AAw/9ec=";
   };
 
-  npmDepsHash = "sha256-26rQxTc2hxYbmvd1dGjF52RqnKNEAn+JmbIA9XJCXQY=";
+  npmDepsHash = "sha256-gW+IIIEgZ505PT8+sU5P7yOYk5SZ2zOGHbuCmU+/Mks=";
 
   buildPhase = ''
     runHook preBuild
