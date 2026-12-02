From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostapd: 2.12 -> 2.12.2
Date: Wed, 02 Dec 2026 10:05:34 +0000
Message-ID: <596531.patch.5b02ff1c4366@nixpkgs.nixlore.dev>
In-Reply-To: <596531@nixpkgs.nixlore.dev>
References: <596531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596531/commits/5b02ff1c43666a4097afb7a61b28d0d081c9c5aa
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lists.infradead.org/pipermail/hostap/2026-December/046256.html
Assisted-by: OpenAI Codex (GPT-6.2 Sol)
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ho/hostapd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 33521041ae8a..be8e5a4f1897 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hostapd";
-  version = "2.12";
+  version = "2.12.2";
 
   src = fetchurl {
     url = "https://w1.fi/releases/hostapd-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-9DUCVhwoukerd+GOGpc9BzYcaMyLFBeOYZvVeWtw6r0=";
+    sha256 = "sha256-9SiGRzKNdhxhiSmls/ASq1NLuq/1l5dfT1MzISbjH0Q=";
   };
 
   nativeBuildInputs = [ pkg-config ];
