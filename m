From: "Aled Lorans" <alorans@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu{8,11,17,21,25,27}: update
Date: Sat, 26 Dec 2026 05:40:45 +0000
Message-ID: <607526.patch.fe27ae014f40@nixpkgs.nixlore.dev>
In-Reply-To: <607526@nixpkgs.nixlore.dev>
References: <607526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607526/commits/fe27ae014f406abd80c482175426743678775e38
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zulu8: 8.0.512 -> 8.0.514
zulu11: 11.0.33 -> 11.0.33.1
zulu17: 17.0.21.0.3 -> 17.0.21.1
zulu21: 21.0.13.0.3 -> 21.0.13.1
zulu25: 25.0.5.0.3 -> 25.0.5.1
zulu27: 27.0.1.0.3 -> 27.0.1.1

JavaFX versions are the same.
---
 .../compilers/zulu/sources/11.json            | 24 +++++++++----------
 .../compilers/zulu/sources/17.json            | 24 +++++++++----------
 .../compilers/zulu/sources/21.json            | 24 +++++++++----------
 .../compilers/zulu/sources/25.json            | 24 +++++++++----------
 .../compilers/zulu/sources/27.json            | 24 +++++++++----------
 .../development/compilers/zulu/sources/8.json | 24 +++++++++----------
 6 files changed, 72 insertions(+), 72 deletions(-)

diff --git a/pkgs/development/compilers/zulu/sources/11.json b/pkgs/development/compilers/zulu/sources/11.json
index 553dc2287f09..ea09ffd84fa0 100644
--- a/pkgs/development/compilers/zulu/sources/11.json
+++ b/pkgs/development/compilers/zulu/sources/11.json
@@ -21,22 +21,22 @@
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "11.92.113",
-      "jdkVersion": "11.0.33",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.113-ca-fx-jdk11.0.33-linux_x64.tar.gz",
-      "hash": "sha256-uz8PSKUfadih/rCT1yXAEGe0hec6p3JAviC7PpmieQY="
+      "zuluVersion": "11.92.201",
+      "jdkVersion": "11.0.33.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.201-ca-fx-jdk11.0.33.1-linux_x64.tar.gz",
+      "hash": "sha256-YwEYHF1pwG+tvPEHbcjrr4xQbHwqU0DsoNi+fIYWdGE="
     },
     "aarch64-linux": {
-      "zuluVersion": "11.92.113",
-      "jdkVersion": "11.0.33",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.113-ca-fx-jdk11.0.33-linux_aarch64.tar.gz",
-      "hash": "sha256-jRIO0uDQJjdZT/3kvbK+jsXJ30upYx0zQTAuoWt1w0o="
+      "zuluVersion": "11.92.201",
+      "jdkVersion": "11.0.33.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.201-ca-fx-jdk11.0.33.1-linux_aarch64.tar.gz",
+      "hash": "sha256-vug7HdmgDgoG1OYnjfrrr5ZqOt6djbfdZ66u0eBHt5M="
     },
     "aarch64-darwin": {
-      "zuluVersion": "11.92.113",
-      "jdkVersion": "11.0.33",
-      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.113-ca-fx-jdk11.0.33-macosx_aarch64.tar.gz",
-      "hash": "sha256-qfwWTxLhtx+W8B57/Keaz0gDE+qaT7PacktvNlqPHdU="
+      "zuluVersion": "11.92.201",
+      "jdkVersion": "11.0.33.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu11.92.201-ca-fx-jdk11.0.33.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-w0P6FX05S9PFTUEmNVkyGnEsf50HwcQeOd34MmdDXGM="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/17.json b/pkgs/development/compilers/zulu/sources/17.json
index 082f8c402d60..9a7d68ece7fb 100644
--- a/pkgs/development/compilers/zulu/sources/17.json
+++ b/pkgs/development/compilers/zulu/sources/17.json
@@ -21,22 +21,22 @@
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "17.70.113",
-      "jdkVersion": "17.0.21.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.113-ca-fx-jdk17.0.21.0.3-linux_x64.tar.gz",
-      "hash": "sha256-UzfgUH7VOfHDX54NPEx2adWUpm5ay5N/hLZal3ehTr0="
+      "zuluVersion": "17.70.201",
+      "jdkVersion": "17.0.21.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.201-ca-fx-jdk17.0.21.1-linux_x64.tar.gz",
+      "hash": "sha256-CpW4AaCEh139quj/OofZJJSq21orzre1l2C52/1P0w8="
     },
     "aarch64-linux": {
-      "zuluVersion": "17.70.113",
-      "jdkVersion": "17.0.21.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.113-ca-fx-jdk17.0.21.0.3-linux_aarch64.tar.gz",
-      "hash": "sha256-6Lbbj9e+qG4x+tNunNtg6SLqgZYoYEP719jFFNi/g+s="
+      "zuluVersion": "17.70.201",
+      "jdkVersion": "17.0.21.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.201-ca-fx-jdk17.0.21.1-linux_aarch64.tar.gz",
+      "hash": "sha256-8Z/dE2Q3QI9dR3eJKkZt7TBF9DWXt4e1zw5O3K2egts="
     },
     "aarch64-darwin": {
-      "zuluVersion": "17.70.113",
-      "jdkVersion": "17.0.21.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.113-ca-fx-jdk17.0.21.0.3-macosx_aarch64.tar.gz",
-      "hash": "sha256-HnylKdHJXL+F3XvJLoaLGqi/W91tvuIo/4auLe7pcVA="
+      "zuluVersion": "17.70.201",
+      "jdkVersion": "17.0.21.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu17.70.201-ca-fx-jdk17.0.21.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-2hEO83vaLTBsRI1HJydX2ii8t+fn57hmR7fSbIhjzVw="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/21.json b/pkgs/development/compilers/zulu/sources/21.json
index 7031a825e009..d5de0f0cc860 100644
--- a/pkgs/development/compilers/zulu/sources/21.json
+++ b/pkgs/development/compilers/zulu/sources/21.json
@@ -21,22 +21,22 @@
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "21.54.109",
-      "jdkVersion": "21.0.13.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.109-ca-fx-jdk21.0.13.0.3-linux_x64.tar.gz",
-      "hash": "sha256-j1Fo9WTGfO88TDcebrJvSAeZVlZZmZ2pqjwUL5YE56w="
+      "zuluVersion": "21.54.201",
+      "jdkVersion": "21.0.13.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.201-ca-fx-jdk21.0.13.1-linux_x64.tar.gz",
+      "hash": "sha256-BmbE+R9r858l6LPveE8pBaPLbBpqlBHWaOWJB3MX67U="
     },
     "aarch64-linux": {
-      "zuluVersion": "21.54.109",
-      "jdkVersion": "21.0.13.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.109-ca-fx-jdk21.0.13.0.3-linux_aarch64.tar.gz",
-      "hash": "sha256-R9lqFXoJ7Zuw0wb/xLY++Q7lVqVC3z9TGMozCxTxcaQ="
+      "zuluVersion": "21.54.201",
+      "jdkVersion": "21.0.13.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.201-ca-fx-jdk21.0.13.1-linux_aarch64.tar.gz",
+      "hash": "sha256-gYt2Qww3aYOhKJKXSut+2BQ9Pu6ccNVYncqwQIiGQgI="
     },
     "aarch64-darwin": {
-      "zuluVersion": "21.54.109",
-      "jdkVersion": "21.0.13.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.109-ca-fx-jdk21.0.13.0.3-macosx_aarch64.tar.gz",
-      "hash": "sha256-ZLVrWErCBgokgOtoSX85mayPk47FcjMlV58LWhmWoSg="
+      "zuluVersion": "21.54.201",
+      "jdkVersion": "21.0.13.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu21.54.201-ca-fx-jdk21.0.13.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-+CVLlBHCXKXgoe36MKaRY/jiIMqPPoNuy9npO3JjRRg="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/25.json b/pkgs/development/compilers/zulu/sources/25.json
index a98a7c0b4eab..524620743e4f 100644
--- a/pkgs/development/compilers/zulu/sources/25.json
+++ b/pkgs/development/compilers/zulu/sources/25.json
@@ -21,22 +21,22 @@
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "25.38.109",
-      "jdkVersion": "25.0.5.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.109-ca-fx-jdk25.0.5.0.3-linux_x64.tar.gz",
-      "hash": "sha256-WNqHHx0S/4NOQIz6nBCtPlylkLxGI9+yQhxEmxlxUYo="
+      "zuluVersion": "25.38.201",
+      "jdkVersion": "25.0.5.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.201-ca-fx-jdk25.0.5.1-linux_x64.tar.gz",
+      "hash": "sha256-67gtw2oUCWg60BkRraKBh+uk5VMJmmk1C+axJQycWdA="
     },
     "aarch64-linux": {
-      "zuluVersion": "25.38.109",
-      "jdkVersion": "25.0.5.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.109-ca-fx-jdk25.0.5.0.3-linux_aarch64.tar.gz",
-      "hash": "sha256-1Rsd2fDNxDuxI2eGUGw6eUDgSvxvejTb0aX0jvYlEvE="
+      "zuluVersion": "25.38.201",
+      "jdkVersion": "25.0.5.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.201-ca-fx-jdk25.0.5.1-linux_aarch64.tar.gz",
+      "hash": "sha256-tLWc75HifU3htjIRLg6Kofyd0cvysbHvHrREWFefov8="
     },
     "aarch64-darwin": {
-      "zuluVersion": "25.38.109",
-      "jdkVersion": "25.0.5.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.109-ca-fx-jdk25.0.5.0.3-macosx_aarch64.tar.gz",
-      "hash": "sha256-jQIuSXlVaAXjjepWUXDMQZKyNT66py1Q/WFURQQoRg8="
+      "zuluVersion": "25.38.201",
+      "jdkVersion": "25.0.5.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu25.38.201-ca-fx-jdk25.0.5.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-zLDxGD/GI6NBQ5/738jVG1uj9kWIKTWP7MA7Kdst/ks="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/27.json b/pkgs/development/compilers/zulu/sources/27.json
index b43d94ebc859..ff12cfcdcba2 100644
--- a/pkgs/development/compilers/zulu/sources/27.json
+++ b/pkgs/development/compilers/zulu/sources/27.json
@@ -21,22 +21,22 @@
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "27.30.109",
-      "jdkVersion": "27.0.1.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.109-ca-fx-jdk27.0.1.0.3-linux_x64.tar.gz",
-      "hash": "sha256-08KSzt/Q/tNkVGAZFpgrd6kH/pXZevw+iGaZNKcOj7Y="
+      "zuluVersion": "27.30.201",
+      "jdkVersion": "27.0.1.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.201-ca-fx-jdk27.0.1.1-linux_x64.tar.gz",
+      "hash": "sha256-JSD0U8f7YhAgbMOLOhKFKBTA97sPKHwXV0RIuw4jnAA="
     },
     "aarch64-linux": {
-      "zuluVersion": "27.30.109",
-      "jdkVersion": "27.0.1.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.109-ca-fx-jdk27.0.1.0.3-linux_aarch64.tar.gz",
-      "hash": "sha256-mwp1dPuwYcEohZ8shZp18EDb9cwBY5SuRNHbIfMBZkI="
+      "zuluVersion": "27.30.201",
+      "jdkVersion": "27.0.1.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.201-ca-fx-jdk27.0.1.1-linux_aarch64.tar.gz",
+      "hash": "sha256-+Yzlq4XhGf43bBelFVB8p0WJVhG/I3AdexzYXS/oBOs="
     },
     "aarch64-darwin": {
-      "zuluVersion": "27.30.109",
-      "jdkVersion": "27.0.1.0.3",
-      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.109-ca-fx-jdk27.0.1.0.3-macosx_aarch64.tar.gz",
-      "hash": "sha256-22GzEF/B5sWHbS/AIwuQrr6kF+xIjHJf1DaoMh37x5U="
+      "zuluVersion": "27.30.201",
+      "jdkVersion": "27.0.1.1",
+      "url": "https://cdn.azul.com/zulu/bin/zulu27.30.201-ca-fx-jdk27.0.1.1-macosx_aarch64.tar.gz",
+      "hash": "sha256-OPdif79OjuZPu6Ro8gIyUfC+1XjuP7Zee9BvCkg1ygg="
     }
   }
 }
diff --git a/pkgs/development/compilers/zulu/sources/8.json b/pkgs/development/compilers/zulu/sources/8.json
index 0d66f5f95a92..10190572d6ee 100644
--- a/pkgs/development/compilers/zulu/sources/8.json
+++ b/pkgs/development/compilers/zulu/sources/8.json
@@ -21,22 +21,22 @@
   },
   "fx": {
     "x86_64-linux": {
-      "zuluVersion": "8.98.0.111",
-      "jdkVersion": "8.0.512",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.111-ca-fx-jdk8.0.512-linux_x64.tar.gz",
-      "hash": "sha256-teWoYHurO3D4vJoeUnpF6U+yCZ2brYnRyODe/BeXa7I="
+      "zuluVersion": "8.98.0.201",
+      "jdkVersion": "8.0.514",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.201-ca-fx-jdk8.0.514-linux_x64.tar.gz",
+      "hash": "sha256-jq3Ab0IlzbdYCpEEKmAI7WPY1TYV1PrXJV+g4d/2O3g="
     },
     "aarch64-linux": {
-      "zuluVersion": "8.98.0.111",
-      "jdkVersion": "8.0.512",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.111-ca-fx-jdk8.0.512-linux_aarch64.tar.gz",
-      "hash": "sha256-2/sS6bpgHxmO1O1LNyGjJrobuMr+Y6jUx3GKTSn4Fic="
+      "zuluVersion": "8.98.0.201",
+      "jdkVersion": "8.0.514",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.201-ca-fx-jdk8.0.514-linux_aarch64.tar.gz",
+      "hash": "sha256-7zJjjCw+y9BZ2HVxtEgel9y9gNJtjB6syLF/psBrEPU="
     },
     "aarch64-darwin": {
-      "zuluVersion": "8.98.0.111",
-      "jdkVersion": "8.0.512",
-      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.111-ca-fx-jdk8.0.512-macosx_aarch64.tar.gz",
-      "hash": "sha256-Hz1A3dFLHVTEmVj1ZOHhG0C7NITpo+CLxgeFHOAWmSA="
+      "zuluVersion": "8.98.0.201",
+      "jdkVersion": "8.0.514",
+      "url": "https://cdn.azul.com/zulu/bin/zulu8.98.0.201-ca-fx-jdk8.0.514-macosx_aarch64.tar.gz",
+      "hash": "sha256-sqiO6GA1MS4dN0hMbAc5KxB8l//LySTVnekAqgOpHUE="
     }
   }
 }
