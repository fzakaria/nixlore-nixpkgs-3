From: "Leonard Hecker" <leonard@hecker.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Address comments
Date: Thu, 10 Dec 2026 15:56:47 +0000
Message-ID: <600389.patch.7ba730bddc9a@nixpkgs.nixlore.dev>
In-Reply-To: <600389@nixpkgs.nixlore.dev>
References: <600389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389/commits/7ba730bddc9aadf5e81a72aba6486d30b28ee718
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210155647.2KXl81MBm_3U-g3XBsBqrTj2H4hm55Rn_sBU_xoiIqg@z>

---
 nixos/modules/services/networking/firewalld/zone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
index 055577085d87..1f6f5b765d0f 100644
--- a/nixos/modules/services/networking/firewalld/zone.nix
+++ b/nixos/modules/services/networking/firewalld/zone.nix
@@ -98,7 +98,7 @@ in
             "%%REJECT%%"
             "DROP"
           ]);
-          description = "Action for packets that doesn't match any rules. If null, ICMP are accepted and all other packets are rejected (default behavior).";
+          description = "Action for packets that doesn't match any rules. If null, ICMP packets are accepted and others are rejected.";
           default = null;
         };
         ingressPriority = mkOption {
