From: "Guido Witmond" <guido@witmond.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fix copy-paste error.
Date: Sun, 17 Sep 2017 18:26:14 +0000
Message-ID: <29503.patch.8cb717cf62cd@nixpkgs.nixlore.dev>
In-Reply-To: <29503@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503/commits/8cb717cf62cdcc24909e65c7ce0b5296a3456d02
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 93a2c4ddf7f7..9f533eedf6e1 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -155,7 +155,7 @@ in
         type = types.bool;
         default = true;
         description = ''
-          Whether dnsmasq should resolve local queries (i.e. add 127.0.0.1 to
+          Whether bind should resolve local queries (i.e. add 127.0.0.1 to
           /etc/resolv.conf, overriding networking.nameserver).
         '';
       };
