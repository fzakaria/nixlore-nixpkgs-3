From: "Valentin Shirokov" <regellosigkeitsaxiom@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Documentation fixes
Date: Mon, 03 Jul 2017 23:23:20 +0000
Message-ID: <27105.patch.2f9799399255@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105/commits/2f9799399255bdacc028092b904f6ea0afc7a09a
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index d0e5b35e42e8..760f8353fb30 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -34,12 +34,12 @@ in
       default = {};
       example = ''
         {
-          "localhost" = [ "foo.bar" ];
+          "127.0.0.1" = [ "foo.bar.baz" ];
           "192.168.0.2" = [ "fileserver.local" "nameserver.local" ];
         };
       '';
       description = ''
-        Locally defined maps of IP addresses to hostnames'
+        Locally defined maps of hostnames to IP addresses.
       '';
     };
 
