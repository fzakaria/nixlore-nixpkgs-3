From: "cwel" <cwel67@muse.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pelikan-na-rowerze: add maintainer
Date: Fri, 25 Dec 2026 01:14:42 +0000
Message-ID: <607098.patch.4b9362b81b65@nixpkgs.nixlore.dev>
In-Reply-To: <607098@nixpkgs.nixlore.dev>
References: <607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607098/commits/4b9362b81b65850b035abab430e20434fe644a7a
X-GitHub-Login: cwelik67
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelikan-na-rowerze/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pe/pelikan-na-rowerze/package.nix b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
index 6707ad94541c..8f65a1c3a423 100644
--- a/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
+++ b/pkgs/by-name/pe/pelikan-na-rowerze/package.nix
@@ -42,5 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "pelikan-na-rowerze";
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ cwelik67 ];
   };
 })
