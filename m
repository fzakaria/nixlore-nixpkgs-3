From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koito: add known vulnerability CVE-2026-72591
Date: Mon, 21 Dec 2026 19:56:01 +0000
Message-ID: <605678.patch.26c0fa408272@nixpkgs.nixlore.dev>
In-Reply-To: <605678@nixpkgs.nixlore.dev>
References: <605678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605678/commits/26c0fa408272f463ee2f7ee00f7d51c13df17691
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3054452789289fc0da632e7eda0d5958df18b21)
---
 pkgs/by-name/ko/koito/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/koito/package.nix b/pkgs/by-name/ko/koito/package.nix
index fd1dc293ed3f..b362d1afb143 100644
--- a/pkgs/by-name/ko/koito/package.nix
+++ b/pkgs/by-name/ko/koito/package.nix
@@ -81,5 +81,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iv-nn ];
     mainProgram = "koito";
+    knownVulnerabilities = [ "CVE-2026-72591" ];
   };
 })
