From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-cli: 0.14.10 -> 0.14.11
Date: Wed, 16 Dec 2026 18:52:31 +0000
Message-ID: <603344.patch.65a4ddb6fd88@nixpkgs.nixlore.dev>
In-Reply-To: <603344@nixpkgs.nixlore.dev>
References: <603344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603344/commits/65a4ddb6fd88101cd2325721ca715521659d0a78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e367bd8d0bf2e53c109149b2180bc90887e8c5e5)
---
 pkgs/by-name/si/signal-cli/deps.json         | 50 ++++++++++----------
 pkgs/by-name/si/signal-cli/libsignal-jni.nix |  6 +--
 pkgs/by-name/si/signal-cli/package.nix       |  4 +-
 3 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/deps.json b/pkgs/by-name/si/signal-cli/deps.json
index 45bf0d5a3890..524f165d9456 100644
--- a/pkgs/by-name/si/signal-cli/deps.json
+++ b/pkgs/by-name/si/signal-cli/deps.json
@@ -2,10 +2,10 @@
  "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
  "!version": 1,
  "https://build-artifacts.signal.org": {
-  "libraries/maven/org/signal#libsignal-client/0.106.1": {
-   "jar": "sha256-ii2pawuueuQx+4ceqGTpIZv3146ss+EcflmGrX9nInQ=",
-   "module": "sha256-HVmM7oqfiDlGUbuywvGfrnqwD6zsjen4MZfcnEiJDTk=",
-   "pom": "sha256-cLkgZmfBd+HfmDIcVzG2TIHyWmm5EOMbmxXBJOa5Dp4="
+  "libraries/maven/org/signal#libsignal-client/0.108.8": {
+   "jar": "sha256-XFqfN8Qu0FmCxn5B9ODbE2VeGz6+VmmtJzCr5N3oFIg=",
+   "module": "sha256-VH/wq09Owcr52884zbaMqU3Glft2D1z1S3dXjT30vb4=",
+   "pom": "sha256-s2Qd+jXhoWGVHFarczxuS8d+arsntdaH4TeKj489Fd8="
   }
  },
  "https://plugins.gradle.org/m2": {
@@ -239,30 +239,30 @@
    "jar": "sha256-TLCXwINEJ5OcAfQWndC6sgBoZzkTNBxbbbJ74adEUJg=",
    "pom": "sha256-Tyrko3hDDkXKlRxwb+fwi3mjzIs33RUelMjU72iW/vY="
   },
-  "com/github/turasa#core-network/2.15.3_unofficial_157": {
+  "com/github/turasa#core-network/2.15.3_unofficial_158": {
    "jar": "sha256-26vp8AyjLdbLI0ECvbynNtfReXFK07V457d77cn7s7M=",
-   "module": "sha256-sPObmwlWwBuCb2o/L5lwaKL9HtD+t3Cqhveo8SswcTM=",
-   "pom": "sha256-D0UrULwBsXYqhTJs0H6ly2j+8O/j/+syUwnGyPYdEHY="
+   "module": "sha256-vRpx6t3+GFh4dLF8FrxSpsu5RLxHExSrTxyMvr1Mwso=",
+   "pom": "sha256-n9RPezlPgyERwLC4caYPdHLlb4VyT0nuGpd5pQGg2/s="
   },
-  "com/github/turasa#serialization/2.15.3_unofficial_157": {
+  "com/github/turasa#serialization/2.15.3_unofficial_158": {
    "jar": "sha256-kbWnLoWYHjtpm/EXAgzU6i/nVDUtxVfL1STghEdaPdI=",
-   "module": "sha256-IQDSrhG+HvFYRxl9KCNA3IAIC2z+mMZThrtTvvL289M=",
-   "pom": "sha256-YeTjyutrZ8F6l77V15hHnKRt4i0eY0CsYdMxt6qJ4cQ="
-  },
-  "com/github/turasa#signal-network/2.15.3_unofficial_157": {
-   "jar": "sha256-AQilt15eMUI38hZ6CMYTB9+j7oKtb2WiOQ74Llv003Q=",
-   "module": "sha256-KRk3HX4EmoRpZy2E6GnM6vgWXv+ykN9f+ii5a16DwcE=",
-   "pom": "sha256-s8OeDs5UchO6DVsSzMEV+vMUhZrVOJgIRtZHNjsQQnE="
-  },
-  "com/github/turasa#signal-service-java/2.15.3_unofficial_157": {
-   "jar": "sha256-pOTaBgTmJCDbIMksP/aDeRoOv/fuZumkKNi2/3E0ZUs=",
-   "module": "sha256-7RSKQIRLgk4V3RNtJ+cBPRHI9pYLHAH0cEdRB/M3Ing=",
-   "pom": "sha256-rQu9qv9hwQKLGQ2/oAJZ0fzN3kxwIz4YTzQjSuMnvJs="
-  },
-  "com/github/turasa#util-jvm/2.15.3_unofficial_157": {
-   "jar": "sha256-sSdVa6D7fzTEKNg/5FjmqFldXIc8H5AYSO+ye4Xr0e0=",
-   "module": "sha256-iusQzLaUdrE+r7n5xD9WQCm3YPKCW4aeK2O0qh+naZ0=",
-   "pom": "sha256-tvsVjK2BOzWDff9tLGzVwoaZgBbQk7NYJkgeCxlaWc0="
+   "module": "sha256-Eb8cuSMKeYNsCeOMEOsf8iUemHpS8Den3fRmJxq/oDQ=",
+   "pom": "sha256-D1XdTIHQ0+mGCiFBtnW0LmZ195nWVQyaGqYF1w1theA="
+  },
+  "com/github/turasa#signal-network/2.15.3_unofficial_158": {
+   "jar": "sha256-luJbId4upmk0q6QqeXunBqqmUxtmgFQc5dMK95gqB3E=",
+   "module": "sha256-ppM+ZXzRk8xpP1TY/7jvQ9VGIxYZ+TU7dcfbIrG7Omw=",
+   "pom": "sha256-9Zid2+YgiDdbm23ZXY80ZEJa5t7/MZWPt73Rd4skyF8="
+  },
+  "com/github/turasa#signal-service-java/2.15.3_unofficial_158": {
+   "jar": "sha256-miEJ3eUoBiRQV9X+BxnfxscUqIT3+jfnW2L4U54wq4c=",
+   "module": "sha256-1rsMmO2c5m61SMADuZ60THiCU/OwiKKJ168X0N8e5hQ=",
+   "pom": "sha256-FNeSaoylZ33b/CuNiwrhWhBbmnhzx30FkPX9kSDRNuk="
+  },
+  "com/github/turasa#util-jvm/2.15.3_unofficial_158": {
+   "jar": "sha256-lQrp376IrOaSWpEPocJSlj6pKau9BwZqIoAzJkFhU6o=",
+   "module": "sha256-c4r0XW8cRWzj3riGX4SmIiyyCEUh0bQqnzquIKGTYvE=",
+   "pom": "sha256-ZjEJ+4vXoRy9oKoO9MwY3I+r2epabm8mN/a/zT1a8oU="
   },
   "com/google/code/findbugs#jsr305/3.0.2": {
    "jar": "sha256-dmrSoHg/JoeWLIrXTO7MOKKLn3Ki0IXuQ4t4E+ko0Mc=",
diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
index 51fb3bc9eea4..4b59412323dd 100644
--- a/pkgs/by-name/si/signal-cli/libsignal-jni.nix
+++ b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libsignal-jni";
-  version = "0.106.1";
+  version = "0.108.8";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oNpdzlRf8T+wheiZLM3kfxeC7YGlg5mxOlON3S9E4CY=";
+    hash = "sha256-U05q3soqpCF3VfqY9h7UN/PugtWuGOaE8852/UUrFIQ=";
   };
 
-  cargoHash = "sha256-bKUfnHyhmX9ee/Bgwos+GOSy0ra7KsdKsIyUUAz7PAw=";
+  cargoHash = "sha256-KJEO3vDi4W+vdw4Ebw3ebzQpKSxO/chi7aIhdqMam6g=";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index 207292e19db2..7470ed44cbfa 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "signal-cli";
-  version = "0.14.10";
+  version = "0.14.11";
 
   src = fetchFromGitHub {
     owner = "AsamK";
     repo = "signal-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lv/rbpfPEDPY3MtVawM/gTIraoj7iO3pUWLixuEH/0Q=";
+    hash = "sha256-mvUWOxlmvMvMZnG6UByYr38pgKLDVJ5sbrWS7BpdsEY=";
   };
 
   nativeBuildInputs = [
