From: "Jonas Hoersch" <coroa@online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autorandr: add coroa as a maintainer
Date: Fri, 04 Oct 2013 07:38:08 +0000
Message-ID: <1039.patch.47a05b9aecc7@nixpkgs.nixlore.dev>
In-Reply-To: <1039@nixpkgs.nixlore.dev>
References: <1039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1039/commits/47a05b9aecc7ea7c8efbd554f3e9aa0ea1e5dd98
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/autorandr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
index d9a727e8a09d..4a95e0890e9e 100644
--- a/pkgs/tools/misc/autorandr/default.nix
+++ b/pkgs/tools/misc/autorandr/default.nix
@@ -35,5 +35,6 @@ in
     meta = {
       description = "Autorandr, automatic display configuration selector based on connected devices";
       homepage = https://github.com/wertarbyte/autorandr;
+      maintainer = [ stdenv.lib.maintainers.coroa ];
     };
   }
