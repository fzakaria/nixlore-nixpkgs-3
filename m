From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nezha-agent: 2.5.2 -> 2.12.0
Date: Sun, 06 Dec 2026 06:03:05 +0000
Message-ID: <598215.patch.cc89a5a69347@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/cc89a5a6934716de5a7c2cfdd37026c489577e51
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (Gemini 4 Hydrogen)
---
 pkgs/by-name/ne/nezha-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index e5322dacb966..68c8dd9609a8 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nezha-agent";
-  version = "2.5.2";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n+YY+Wf/WZrrQR0RljwDyB8blqnnl39Sc5LbDeHrSy4=";
+    hash = "sha256-LKBauQQ1g1ipr4zFb1NRhYKLpXAimel8EH/hwJA+qsg=";
   };
 
-  vendorHash = "sha256-Kvp7rxx70bOjsNB0uz3egIHz4e7O/5dYTfOeMexzOdI=";
+  vendorHash = "sha256-+pBC7maerxV1ZpTgdk1QneN7L5xeXhjqrCNrHBsZgrM=";
 
   ldflags = [
     "-s"
