From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] Explicitly build postgresql 9.4, too.
Date: Mon, 09 May 2016 09:03:32 +0000
Message-ID: <15315.patch.01cab8a3b0eb@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/01cab8a3b0eba462110c9dc8b7993f2f5a19e337
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-flyingcircus.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-flyingcircus.nix b/nixos/release-flyingcircus.nix
index b6304e831566..dd2729983999 100644
--- a/nixos/release-flyingcircus.nix
+++ b/nixos/release-flyingcircus.nix
@@ -146,6 +146,7 @@ in rec {
       php
       postgresql92
       postgresql93
+      postgresql94
       python
       rsyslog
       stdenv
