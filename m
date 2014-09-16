From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed a missing hash in ruby/generated.nix
Date: Tue, 16 Sep 2014 13:53:53 +0000
Message-ID: <4118.patch.a0c260fab2f4@nixpkgs.nixlore.dev>
In-Reply-To: <4118@nixpkgs.nixlore.dev>
References: <4118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4118/commits/a0c260fab2f429851a272e4036f77e5a7db494a3
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/generated.nix b/pkgs/development/interpreters/ruby/generated.nix
index ea54cad2d953..fc016f349065 100644
--- a/pkgs/development/interpreters/ruby/generated.nix
+++ b/pkgs/development/interpreters/ruby/generated.nix
@@ -370,7 +370,7 @@ simple to do.  Currently the following builder objects are supported:
       };
       name = ''builder-3.2.2'';
       requiredGems = [  ];
-      sha256 = ''no hash'';
+      sha256 = ''14fii7ab8qszrvsvhz6z2z3i4dw0h41a62fjr2h1j8m41vbrmyv2'';
     };
     buildr_1_4_20 = {
       basename = ''buildr'';
