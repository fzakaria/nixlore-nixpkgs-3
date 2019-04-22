From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: 3.7.0 -> 3.7.1
Date: Mon, 22 Apr 2019 10:03:53 +0000
Message-ID: <60015.patch.2a3c7bf04fba@nixpkgs.nixlore.dev>
In-Reply-To: <60015@nixpkgs.nixlore.dev>
References: <60015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60015/commits/2a3c7bf04fba93a8849c20635166fa91db90488f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required bump by mozc
---
 pkgs/development/libraries/protobuf/3.7.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/3.7.nix b/pkgs/development/libraries/protobuf/3.7.nix
index 8a3f9a563212..9bfb307e3286 100644
--- a/pkgs/development/libraries/protobuf/3.7.nix
+++ b/pkgs/development/libraries/protobuf/3.7.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }:
 
 callPackage ./generic-v3.nix {
-  version = "3.7.0";
-  sha256 = "0nlxif4cajqllsj2vdh7zp14ag48fb8lsa64zmq8625q9m2lcmdh";
+  version = "3.7.1";
+  sha256 = "00zkijvj80bmhlj8290x4bc416mng2dlbzwc4bkvfmbal1fx93m2";
 }
