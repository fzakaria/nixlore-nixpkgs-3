From: "Katyucha" <sylvain.luce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] delete lines
Date: Fri, 26 May 2017 16:14:27 +0000
Message-ID: <26130.patch.3f693e5f9be4@nixpkgs.nixlore.dev>
In-Reply-To: <26130@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130/commits/3f693e5f9be4e02d52807b4573d46a2c5c31d11e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vault.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
index 314bf59804d5..eae3a8ca6188 100644
--- a/nixos/modules/services/security/vault.nix
+++ b/nixos/modules/services/security/vault.nix
@@ -27,7 +27,6 @@ let
 
       tls_min_version = "${cfg.listener.tls_min_version}" 
 
-
       ${optionalString (cfg.listener.tls_cipher_suites != null)''
         tls_cipher_suites = \"${cfg.listener.tls_cipher_suites}\"
       ''}
