From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dalfox: 3.3.0 -> 3.4.0
Date: Sun, 27 Dec 2026 15:23:40 +0000
Message-ID: <608097.patch.5bd5178ce04c@nixpkgs.nixlore.dev>
In-Reply-To: <608097@nixpkgs.nixlore.dev>
References: <608097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608097/commits/5bd5178ce04cd1f612f47e867074a04c5f4577a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dalfox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dalfox/package.nix b/pkgs/by-name/da/dalfox/package.nix
index 15b2e9233c31..e918c9b2b627 100644
--- a/pkgs/by-name/da/dalfox/package.nix
+++ b/pkgs/by-name/da/dalfox/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dalfox";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "hahwul";
     repo = "dalfox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XridFkaNi9jPiedPF1pkpz229qbzNyA1aasiDeqxXsg=";
+    hash = "sha256-ZqPQCgiYV93VPXAQCs8ZZI6Qft6mGowvTTCIrf0+rtU=";
   };
 
-  cargoHash = "sha256-62TKzWeaT+WvOaR8SZJcL/jzz0Rm4jD8g82jJFin70Y=";
+  cargoHash = "sha256-rPUy8/7bjwKsWm9px5IhkeZy1CdhzbgDWNYf4ifLuSI=";
 
   nativeBuildInputs = [ pkg-config ];
 
