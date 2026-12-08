From: "Maxim" <palshin.maxim.alekseevich@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nyaterm: 2.1.1 -> 2.1.5
Date: Tue, 08 Dec 2026 03:55:09 +0000
Message-ID: <599059.patch.c0bc28ed525a@nixpkgs.nixlore.dev>
In-Reply-To: <599059@nixpkgs.nixlore.dev>
References: <599059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599059/commits/c0bc28ed525ad3fbb53320f1838c7cde09205527
X-GitHub-Login: maxim-palshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ny/nyaterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ny/nyaterm/package.nix b/pkgs/by-name/ny/nyaterm/package.nix
index 17432af094cf..85495317e562 100644
--- a/pkgs/by-name/ny/nyaterm/package.nix
+++ b/pkgs/by-name/ny/nyaterm/package.nix
@@ -27,17 +27,17 @@
 # GPUI uses std::mem::DropGuard, stabilized in Rust 1.100.
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nyaterm";
-  version = "2.1.1";
+  version = "2.1.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nyakang";
     repo = "nyaterm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dc3kowDZohYZU/50TMtD4R/afzyxXSuxsgt9SWnfTkI=";
+    hash = "sha256-uHxK23KrYYWs6CgdkSxdIIYJlngU1uFIT3zycN3I93g=";
   };
 
-  cargoHash = "sha256-z6zRiS8+2Ye8OpqcXGnTZwrEJ6FJ0KIKroGf9AYG1mo=";
+  cargoHash = "sha256-4mnaaYQ3EfPxg4tGE7IoJuaH9hpK6YiMUSUoP518a7w=";
 
   nativeBuildInputs = [
     cmake
