From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookorbit: add known vulnerability CVE-2026-160865
Date: Sat, 02 Jan 2027 14:35:52 +0000
Message-ID: <610642.patch.4e00b2fd7df8@nixpkgs.nixlore.dev>
In-Reply-To: <610642@nixpkgs.nixlore.dev>
References: <610642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610642/commits/4e00b2fd7df8fdb8e87813a2cc6e893b891d5499
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookorbit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index da961b31c1a9..e22a6f94c02a 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -142,5 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ iv-nn ];
     mainProgram = "bookorbit";
     platforms = lib.platforms.all;
+    knownVulnerabilities = [ "CVE-2026-160865" ];
   };
 })
