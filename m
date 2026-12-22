From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] qui: use fetcherVersion 5
Date: Tue, 22 Dec 2026 17:26:29 +0000
Message-ID: <606041.patch.308964b9372e@nixpkgs.nixlore.dev>
In-Reply-To: <606041@nixpkgs.nixlore.dev>
References: <606041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606041/commits/308964b9372eb793c190ed03f2680db6db4181c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 7c42894255a18c1cc231983609f3779466ad3333)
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
