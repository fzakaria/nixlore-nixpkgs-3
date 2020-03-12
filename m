From: "Zhenhao Li" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upgraded scala-lang.scala and scala-lang.scala
Date: Thu, 12 Mar 2020 21:21:46 +0000
Message-ID: <82440.patch.ceca60e16fb6@nixpkgs.nixlore.dev>
In-Reply-To: <82440@nixpkgs.nixlore.dev>
References: <82440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82440/commits/ceca60e16fb613f9801c8ed312ef63e91325a970
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since vscode 1.43 is already on the master branch, this change will work fine (1.42 is required).
---
 pkgs/misc/vscode-extensions/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index b4ec1d2d6968..e0f25ed1ad9a 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -144,8 +144,8 @@ in
     mktplcRef = {
       name = "scala";
       publisher = "scala-lang";
-      version = "0.3.8";
-      sha256 = "17dl10m3ayf57sqgil4mr9fjdm7i8gb5clrs227b768pp2d39ll9";
+      version = "0.3.9";
+      sha256 = "0l6zrpp2klqdym977zygmbzf0478lbqmivcxa2xmqyi34c9vwli7";
     };
     meta = {
       license = stdenv.lib.licenses.mit;
@@ -156,8 +156,8 @@ in
     mktplcRef = {
       name = "metals";
       publisher = "scalameta";
-      version = "1.6.3";
-      sha256 = "1mc3awybzd2ql1b86inirhsw3j2c7cs0b0nvbjp38jjpq674bmj7";
+      version = "1.8.0";
+      sha256 = "0r1r96xclr8c3rjgs944zdim9rjq6hfajvv7yh3hn75cy684bck5";
     };
     meta = {
       license = stdenv.lib.licenses.asl20;
