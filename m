From: "Max Gonzih" <gonzih@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add mopidy-mopify package to list of top-level packages
Date: Thu, 04 Dec 2014 17:23:39 +0000
Message-ID: <5223.patch.0dd9d5d7d2e2@nixpkgs.nixlore.dev>
In-Reply-To: <5223@nixpkgs.nixlore.dev>
References: <5223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5223/commits/0dd9d5d7d2e2bc7297728ddf48030fb0bc010b7d
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aedafb97ac67..03fdab6f0eba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10214,6 +10214,8 @@ let
 
   mopidy-moped = callPackage ../applications/audio/mopidy-moped { };
 
+  mopidy-mopify = callPackage ../applications/audio/mopidy-mopify { };
+
   mozilla = callPackage ../applications/networking/browsers/mozilla {
     inherit (gnome) libIDL;
   };
