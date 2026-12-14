From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchyourlan: add known vulnerability
Date: Mon, 14 Dec 2026 10:51:54 +0000
Message-ID: <602275.patch.209b70a9efa8@nixpkgs.nixlore.dev>
In-Reply-To: <602275@nixpkgs.nixlore.dev>
References: <602275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602275/commits/209b70a9efa86dc065b65b0ff24476b9036dce9d
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
