From: "varchargvg" <varunsaighanta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nmcli-hotspot: init at 0.1.1
Date: Tue, 15 Dec 2026 10:59:39 +0000
Message-ID: <602723.patch.ace8e370c296@nixpkgs.nixlore.dev>
In-Reply-To: <602723@nixpkgs.nixlore.dev>
References: <602723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602723/commits/ace8e370c296da45fb8a7db960387d182e8d081b
X-GitHub-Login: varchargvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmcli-hotspot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
index 6901cb0a4d0f..5a384371e925 100644
--- a/pkgs/by-name/nm/nmcli-hotspot/package.nix
+++ b/pkgs/by-name/nm/nmcli-hotspot/package.nix
@@ -11,6 +11,7 @@
   procps,
 }:
 
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmcli-hotspot";
   version = "0.1.1";
