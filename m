From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Git close-bracket
Date: Thu, 02 Nov 2017 08:51:35 +0000
Message-ID: <31122.patch.4c5b9f442ce9@nixpkgs.nixlore.dev>
In-Reply-To: <31122@nixpkgs.nixlore.dev>
References: <31122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31122/commits/4c5b9f442ce950f3f218be14c32affaeccd0d664
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index a4017feddb50..fb011019f7f5 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -150,7 +150,8 @@ in
           See
           <literal>https://letsencrypt.org/docs/staging-environment</literal>
           for more detail.
-      ''; };
+        '';
+      };
 
       certs = mkOption {
         default = { };
