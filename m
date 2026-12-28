From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 2.5.1 -> 2.6.1
Date: Mon, 28 Dec 2026 11:54:38 +0000
Message-ID: <608438.patch.30ed9a891a46@nixpkgs.nixlore.dev>
In-Reply-To: <608438@nixpkgs.nixlore.dev>
References: <608438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608438/commits/30ed9a891a466d5b9d8d1e1091920304cfbe1930
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index c8e1153b77fa..a3caaca677fe 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "2.5.1";
+  version = "2.6.1";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OUihmDmiZMfPRw4jn69jSKHJYVvMry6BDeMumEm/4g0=";
+    hash = "sha256-lXT4HrCpHvrSz6TfVaKp1UIj/AARs06t/RpBD23UtKc=";
   };
 
-  cargoHash = "sha256-LR6eNnBXZhC9mURqR+2fLNfyK7EvkrdP/+eB8JxFrrA=";
+  cargoHash = "sha256-o9OomJRRttSUsrwz3Q7N6YAQkUJg9tZ0HQiw18Hv95c=";
 
   nativeBuildInputs = [ pkg-config ];
 
