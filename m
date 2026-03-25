From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.punq: sort package registration
Date: Wed, 25 Mar 2026 11:51:15 +0000
Message-ID: <503348.patch.c0e1c2cb9b79@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/c0e1c2cb9b79b241bea1d0c00e121944aa44fe60
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260325115115.btOf0YkQ4LmWvCIpWTYDjGM5tP593QuKXGocER-wkGA@z>

Assisted-by: Codex (OpenAI GPT-6.2 Astra)
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14c35639e667..bb564d8cde74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14603,10 +14603,10 @@ self: super: with self; {
 
   pulumiverse-talos = callPackage pkgs.pulumiPackages.pulumiverse-talos.sdks.python.override { };
 
-  puppetparser = callPackage ../development/python-modules/puppetparser { };
-
   punq = callPackage ../development/python-modules/punq { };
 
+  puppetparser = callPackage ../development/python-modules/puppetparser { };
+
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
