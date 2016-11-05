From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update cjdns.nix
Date: Sat, 05 Nov 2016 08:21:30 +0000
Message-ID: <20177.patch.6766efbc2098@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177/commits/6766efbc209830c3a5d5afd8c3e8efef523cfb4b
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whitespace
---
 nixos/modules/services/networking/cjdns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
index 9718ca416783..839a5bf07389 100644
--- a/nixos/modules/services/networking/cjdns.nix
+++ b/nixos/modules/services/networking/cjdns.nix
@@ -242,7 +242,7 @@ in
                 | ${pkg}/bin/cjdroute
          ''
       );
-      
+
       serviceConfig = {
         Type = "forking";
         Restart = "always";
