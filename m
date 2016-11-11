From: "dyrnade" <gurescicem@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] added terminix package
Date: Fri, 11 Nov 2016 15:07:12 +0000
Message-ID: <20346.patch.bea4d9f6b316@nixpkgs.nixlore.dev>
In-Reply-To: <20346@nixpkgs.nixlore.dev>
References: <20346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20346/commits/bea4d9f6b3169fd74d1fbdd9f46b5fe93292a4ff
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e6a3f16f569..f8cd1b190ea5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17506,4 +17506,6 @@ in
   nitrokey-app = callPackage ../tools/security/nitrokey-app { };
 
   fpm2 = callPackage ../tools/security/fpm2 { };
+
+  terminix = callPackage ../applications/misc/terminix { };
 }
