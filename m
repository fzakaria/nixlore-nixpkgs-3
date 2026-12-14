From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koito: add known vulnerability CVE-2026-72591
Date: Mon, 14 Dec 2026 13:47:34 +0000
Message-ID: <602329.patch.b30544527892@nixpkgs.nixlore.dev>
In-Reply-To: <602329@nixpkgs.nixlore.dev>
References: <602329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602329/commits/b3054452789289fc0da632e7eda0d5958df18b21
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koito/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/koito/package.nix b/pkgs/by-name/ko/koito/package.nix
index ac0f34192312..ccc6f402ec7d 100644
--- a/pkgs/by-name/ko/koito/package.nix
+++ b/pkgs/by-name/ko/koito/package.nix
@@ -76,5 +76,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iv-nn ];
     mainProgram = "koito";
+    knownVulnerabilities = [ "CVE-2026-72591" ];
   };
 })
