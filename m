From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtop: 0.11.4 -> 0.11.5
Date: Mon, 28 Dec 2026 20:41:34 +0000
Message-ID: <608653.patch.913c2ebab5b9@nixpkgs.nixlore.dev>
In-Reply-To: <608653@nixpkgs.nixlore.dev>
References: <608653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608653/commits/913c2ebab5b9260bab55316f9606431772d74911
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtop/package.nix b/pkgs/by-name/dt/dtop/package.nix
index c3b5b6d6abfc..8829b1feeb5b 100644
--- a/pkgs/by-name/dt/dtop/package.nix
+++ b/pkgs/by-name/dt/dtop/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dtop";
-  version = "0.11.4";
+  version = "0.11.5";
 
   src = fetchFromGitHub {
     owner = "amir20";
     repo = "dtop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-byRWzqKc5Xl9qAicNT/scuqO9WZSV2z+AFW7zsSnQvU=";
+    hash = "sha256-PHnM/Bugd1C0IUkWSrUpxVf2qnCi3JfzIFI0S7ZYVUk=";
   };
 
-  cargoHash = "sha256-vTT80iBUAFWqyhGj6bsNgNxqA3TS99FueC07fUyps78=";
+  cargoHash = "sha256-VKmNgUIXby0nggGz341m0k8Oq9G3Y+HPXu6yXVDMnbI=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
