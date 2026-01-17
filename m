From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fantomas: 7.0.3 -> 8.1.3
Date: Sat, 17 Jan 2026 10:40:07 +0000
Message-ID: <480980.patch.496d528f92fe@nixpkgs.nixlore.dev>
In-Reply-To: <480980@nixpkgs.nixlore.dev>
References: <480980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480980/commits/496d528f92fe2607c47929fb810e47ed50e78956
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fantomas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fantomas/package.nix b/pkgs/by-name/fa/fantomas/package.nix
index 6bb2fccf315b..e52e63951de8 100644
--- a/pkgs/by-name/fa/fantomas/package.nix
+++ b/pkgs/by-name/fa/fantomas/package.nix
@@ -2,9 +2,9 @@
 
 buildDotnetGlobalTool {
   pname = "fantomas";
-  version = "7.0.3";
+  version = "8.1.3";
 
-  nugetHash = "sha256-0XlfV7SxXPDnk/CjkUesJSaH0cxlNHJ+Jj86zNUhkNA=";
+  nugetHash = "sha256-qEbMjuW7wxJib1aenmWhRFvmYeeeKK8KgYmXK83trD8=";
 
   meta = {
     description = "F# source code formatter";
