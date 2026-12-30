From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] parallel: 20261022 -> 20261222
Date: Wed, 30 Dec 2026 18:47:09 +0000
Message-ID: <609532.patch.28e95482b043@nixpkgs.nixlore.dev>
In-Reply-To: <609532@nixpkgs.nixlore.dev>
References: <609532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609532/commits/28e95482b04334bc103833c4e68b5455c67927a2
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 navidrome-cli                        | Bin 0 -> 16520 bytes
 pkgs/by-name/pa/parallel/package.nix |  16 +++++-----------
 2 files changed, 5 insertions(+), 11 deletions(-)
 create mode 100755 navidrome-cli

diff --git a/navidrome-cli b/navidrome-cli
new file mode 100755
index 0000000000000000000000000000000000000000..c5818b9e47d7a898e2d9a420be3af22001834972
GIT binary patch
literal 16520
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
GmjM8V)WCcI

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/pa/parallel/package.nix b/pkgs/by-name/pa/parallel/package.nix
index 168c4927147a..a2c4396cbc15 100644
--- a/pkgs/by-name/pa/parallel/package.nix
+++ b/pkgs/by-name/pa/parallel/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parallel";
-  version = "20261022";
+  version = "20261222";
 
   src = fetchurl {
     url = "mirror://gnu/parallel/parallel-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-T7DS1NFKTvZEjHiMsrz96fvgC41L3GN6fkwI+MVFOlU=";
+    hash = "sha256-Ev/yTx540NfIrmiJeQUWIiYJhyPA5eWPqsvsBg6oTX8=";
   };
 
   outputs = [
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     substituteInPlace Makefile.in \
-      --replace '$(DESTDIR)$(bindir)/parallel --shell-completion' '${lib.getExe buildPackages.parallel} --shell-completion'
+      --replace-fail '$(DESTDIR)$(bindir)/parallel --shell-completion' '${lib.getExe buildPackages.parallel} --shell-completion'
   '';
 
   preInstall = ''
@@ -56,14 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
       }"
   '';
 
-  # Force run `check` instead of the `tests` target, because the `test` target depends on a private testsuite.
-  # The reason `check` isn't used by default is due to it failing when selecting the target to run. (due to stdenv not overriding the Makefiles SHELL variable from `/bin/bash`).
-  #
-  # See:
-  #   https://github.com/NixOS/nixpkgs/blob/ef4f672aa2be8b268a4280e8e2a68cd97a4cf67b/pkgs/stdenv/generic/setup.sh#L1541
-  #   https://github.com/NixOS/nixpkgs/blob/ef4f672aa2be8b268a4280e8e2a68cd97a4cf67b/pkgs/stdenv/generic/setup.sh#L1555
-  checkTarget = "check";
-  doCheck = true;
+  # There aren't any checks shipped.
+  doCheck = false;
 
   meta = {
     description = "Shell tool for executing jobs in parallel";
