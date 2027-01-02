From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bookorbit: remove known vulnerabilities CVE-2026-160865
Date: Sat, 02 Jan 2027 14:49:53 +0000
Message-ID: <610647.patch.ecd7db5fa25d@nixpkgs.nixlore.dev>
In-Reply-To: <610647@nixpkgs.nixlore.dev>
References: <610647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610647/commits/ecd7db5fa25d8cd4970a46a8e224a12244f0d15e
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it is fixed in 3.14.
---
 pkgs/by-name/bo/bookorbit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index ea8b668fa010..dd702d3983c7 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -144,6 +144,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ iv-nn ];
     mainProgram = "bookorbit";
     platforms = lib.platforms.all;
-    knownVulnerabilities = [ "CVE-2026-160865" ];
   };
 })
