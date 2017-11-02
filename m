From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixing closing brackets
Date: Thu, 02 Nov 2017 08:51:34 +0000
Message-ID: <31122.patch.8366e70f6a29@nixpkgs.nixlore.dev>
In-Reply-To: <31122@nixpkgs.nixlore.dev>
References: <31122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31122/commits/8366e70f6a294d7ff74f7d57e2cdbc58c8752a8b
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index f89aa04bf00d..a4017feddb50 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -149,7 +149,8 @@ in
 
           See
           <literal>https://letsencrypt.org/docs/staging-environment</literal>
-          for more detail.  ''; };
+          for more detail.
+      ''; };
 
       certs = mkOption {
         default = { };
