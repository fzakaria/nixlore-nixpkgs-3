From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove deprecated 2bwm alias
Date: Fri, 20 Apr 2018 14:51:40 +0000
Message-ID: <39261.patch.e6dc5ee85cca@nixpkgs.nixlore.dev>
In-Reply-To: <39261@nixpkgs.nixlore.dev>
References: <39261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39261/commits/e6dc5ee85cca39ad12113febaebb8d9ea1e066cc
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24ad2699e56b..437ace842f32 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -25,7 +25,6 @@ in
 
 mapAliases (rec {
   _2048-in-terminal = "2048-in-terminal"; # added 2017-01-16
-  _2bwm = "2bwm"; # added 2017-01-16
   _389-ds-base = "389-ds-base"; # added 2017-01-16
   _90secondportraits = "90secondsportraits"; # added 2017-01-16
   accounts-qt = libsForQt5.accounts-qt; # added 2015-12-19
