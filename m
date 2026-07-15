From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dart.sqlite3: add SQLCipher hashes for 3.5.1
Date: Wed, 15 Jul 2026 04:26:46 +0000
Message-ID: <542066.patch.287dfbf45357@nixpkgs.nixlore.dev>
In-Reply-To: <542066@nixpkgs.nixlore.dev>
References: <542066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542066/commits/287dfbf4535771d315c524950910ba216c76e295
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (GPT-5.6 Sol)
---
 .../dart/package-source-builders/sqlite3/default.nix          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index 33288509712a..0a8b470079a5 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -23,7 +23,7 @@ let
             Please add the system alias mapping if it exists, note that you will also have to add used version hashes for that system below'')
         }.so";
         sha256 =
-          {
+          rec {
             _3_9_2-aarch64-linux = "sha256-J0qIEIBmr+Q/+XNKuiAl8KVZWnvI2sGiwXJZTiO/bQQ=";
             _3_9_2-x86_64-linux = "sha256-nqFuWMFINfKJNuBPI51NolZuZ7fS8T+2y36K2rZiyYw=";
             _3_9_1-aarch64-linux = "sha256-scnT0Lcjjc1YKwLNTbyh3x7FtN2HhpJaTauHQOZevVk=";
@@ -32,6 +32,8 @@ let
             _3_7_0-x86_64-linux = "sha256-ncTXhpLnz7shUSvmBkmLknrRpxPAexho/wMEp1Sja3I=";
             _3_5_0-aarch64-linux = "sha256-m2Op1KowdxErQ9nFa1+0TIshwjBSdXdrnlsyO4mULos=";
             _3_5_0-x86_64-linux = "sha256-GH+3MhYXTwWD7WmEHzc8wecYcaOcCXsy93UWiEjh6Eo=";
+            _3_5_1-aarch64-linux = _3_5_0-aarch64-linux;
+            _3_5_1-x86_64-linux = _3_5_0-x86_64-linux;
             _3_5_2-aarch64-linux = "sha256-LMKxM9hJXdCGytVuYSro3iYbMuDwDk6fcqvzVYHD7s0=";
             _3_5_2-x86_64-linux = "sha256-RdsYQ+ujyR16Ip72A7u2o7uavqtDC72V26pAJAxxOAk=";
           }
