From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Typo
Date: Tue, 02 Jan 2018 16:41:36 +0000
Message-ID: <33334.patch.a5fdc421ff4e@nixpkgs.nixlore.dev>
In-Reply-To: <33334@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334/commits/a5fdc421ff4e2c28ebb46508b739a51b629df0dd
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7d8c8fa4b3f..960c1030ca63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9794,6 +9794,7 @@ in {
   jabberbot = callPackage ../development/python-modules/jabberbot {};
 
   jedi = callPackage ../development/python-modules/jedi { };
+
   jellyfish = buildPythonPackage rec {
     version = "0.5.6";
     name = "jellyfish-${version}";
