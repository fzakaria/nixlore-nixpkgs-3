From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] lean4: add alejo7797 to maintainers
Date: Thu, 12 Nov 2026 23:14:36 +0000
Message-ID: <587419.patch.393f09ad68ec@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419/commits/393f09ad68ecf0c0292a6b0a30e8b3cc3a61ac61
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112231436.ei0aNF4tocEnEOqwQ9faYtD7dHMOBzykWkIkd35StqI@z>

---
 pkgs/by-name/le/lean4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 8eeaa1eb0111..b6d379300539 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -116,6 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       jthulhu
       nadja-y
       niklashh
+      alejo7797
     ];
     mainProgram = "lean";
   };
