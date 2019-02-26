From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] datadog-agent: 6.8.3 -> 6.9.0
Date: Tue, 26 Feb 2019 16:19:48 +0000
Message-ID: <56413.patch.47be5473a2f1@nixpkgs.nixlore.dev>
In-Reply-To: <56413@nixpkgs.nixlore.dev>
References: <56413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56413/commits/47be5473a2f1bd9b53a16489c991ccd14afc24a3
X-GitHub-Login: BenSchZA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73b317d923ba1f7b35c06b2b7bf1036395a0b93f)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/tools/networking/dd-agent/6.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/6.nix b/pkgs/tools/networking/dd-agent/6.nix
index a4a3cc86f97b..16955f9c4f1a 100644
--- a/pkgs/tools/networking/dd-agent/6.nix
+++ b/pkgs/tools/networking/dd-agent/6.nix
@@ -6,14 +6,14 @@ let
 
 in buildGoPackage rec {
   name = "datadog-agent-${version}";
-  version = "6.8.3";
+  version = "6.9.0";
   owner   = "DataDog";
   repo    = "datadog-agent";
 
   src = fetchFromGitHub {
     inherit owner repo;
     rev    = "${version}";
-    sha256 = "18kk3f10pbcxplshxzbblga6bqlkk5mgy536yy27j463l4xps92q";
+    sha256 = "1ddzml9ip5nm5z6cmnsrqxlmcr8411qlyr05hky7yn1dacin9ifw";
   };
 
   subPackages = [
