From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] qui: use fetcherVersion 5
Date: Mon, 21 Dec 2026 23:17:46 +0000
Message-ID: <605759.patch.7c42894255a1@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/7c42894255a18c1cc231983609f3779466ad3333
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231746.5dzwUN5jasojnCTT-wWT33aJIU0GwxmFWbeYvmlbQGo@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 20d612273952..b8d2fabb45a2 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -85,8 +85,8 @@ buildGoModule (finalAttrs: {
           sourceRoot
           ;
         pnpm = pnpm_11;
-        fetcherVersion = 4;
-        hash = "sha256-8cJSVX/9PISOxoPgWChzj8vm/NSzbBsTZEc7t//Ue7g=";
+        fetcherVersion = 5;
+        hash = "sha256-O7r/cDmKxP5IiWmGk4vcFwXzPykwOFXpfDoACa/T0kE=";
       };
 
       installPhase = ''
