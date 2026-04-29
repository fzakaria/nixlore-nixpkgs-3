From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remmina: add librsvg for SVG icons
Date: Wed, 29 Apr 2026 05:50:14 +0000
Message-ID: <514651.patch.15850192eba1@nixpkgs.nixlore.dev>
In-Reply-To: <514651@nixpkgs.nixlore.dev>
References: <514651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514651/commits/15850192eba1506d7d6bc5d09dc0050e82424b5d
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/re/remmina/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index 1ea806ff6d53..f543422278d4 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -24,6 +24,7 @@
   libappindicator,
   libvncserver,
   libpthread-stubs,
+  librsvg,
   libxdmcp,
   libxkbcommon,
   libsecret,
@@ -85,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     libvncserver
     libpthread-stubs
+    librsvg
     libxdmcp
     libxkbcommon
     libsoup_3
