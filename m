From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libation: add theCapypara as maintainer
Date: Sat, 02 Jan 2027 15:38:01 +0000
Message-ID: <610659.patch.106912e290cd@nixpkgs.nixlore.dev>
In-Reply-To: <610659@nixpkgs.nixlore.dev>
References: <610659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610659/commits/106912e290cdad70f251d960ef84351dc84c4984
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 1a454476b029..e44d55e36b61 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -87,6 +87,7 @@ buildDotnetModule rec {
     maintainers = with lib.maintainers; [
       tomasajt
       tebriel
+      theCapypara
     ];
   };
 }
