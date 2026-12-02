From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostapd: 2.12 -> 2.12.1
Date: Wed, 02 Dec 2026 10:05:34 +0000
Message-ID: <596531.patch.091ed9cc8e95@nixpkgs.nixlore.dev>
In-Reply-To: <596531@nixpkgs.nixlore.dev>
References: <596531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596531/commits/091ed9cc8e9532e1515a8605ced07bbb3dd4e452
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lists.infradead.org/pipermail/hostap/2026-December/046152.html
Assisted-by: OpenAI Codex (GPT-6.2 Sol)
---
 pkgs/by-name/ho/hostapd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 33521041ae8a..92aa35a00b4f 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hostapd";
-  version = "2.12";
+  version = "2.12.1";
 
   src = fetchurl {
     url = "https://w1.fi/releases/hostapd-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-9DUCVhwoukerd+GOGpc9BzYcaMyLFBeOYZvVeWtw6r0=";
+    sha256 = "sha256-mUv65rQndAHrNKYFyBg1BUCO6F7aTZZINmpDAKoEkxw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
