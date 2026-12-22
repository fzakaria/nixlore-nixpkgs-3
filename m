From: "Siddiq" <143737097+mohaids@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/usbguard: add mohaids to maintainers
Date: Tue, 22 Dec 2026 03:36:26 +0000
Message-ID: <605836.patch.df1b7ea7fcaf@nixpkgs.nixlore.dev>
In-Reply-To: <605836@nixpkgs.nixlore.dev>
References: <605836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605836/commits/df1b7ea7fcafe1e3c8af84776e219f709310b50f
X-GitHub-Login: mohaids
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/usbguard.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index d9b9541a1d91..692ccef4a319 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -307,4 +307,6 @@ in
       [ "services" "usbguard" "implicitPolicyTarget" ]
     )
   ];
+
+  meta.maintainers = [ lib.maintainers.mohaids ];
 }
