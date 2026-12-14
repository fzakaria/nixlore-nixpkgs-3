From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchyourlan: add known vulnerability
Date: Mon, 14 Dec 2026 11:29:24 +0000
Message-ID: <602287.patch.d4571e9d4382@nixpkgs.nixlore.dev>
In-Reply-To: <602287@nixpkgs.nixlore.dev>
References: <602287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602287/commits/d4571e9d43825b705eb804dac028ddca2b89e634
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 209b70a9efa86dc065b65b0ff24476b9036dce9d)
---
 pkgs/by-name/wa/watchyourlan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/watchyourlan/package.nix b/pkgs/by-name/wa/watchyourlan/package.nix
index 667166d7be3a..4b5187ca17ce 100644
--- a/pkgs/by-name/wa/watchyourlan/package.nix
+++ b/pkgs/by-name/wa/watchyourlan/package.nix
@@ -40,5 +40,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "WatchYourLAN";
     maintainers = [ lib.maintainers.iv-nn ];
+    knownVulnerabilities = [ "CVE-2026-134850" ];
   };
 })
