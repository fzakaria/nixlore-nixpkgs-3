From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] xi-core: bump
Date: Tue, 16 Oct 2018 22:19:43 +0000
Message-ID: <48593.patch.56ca936d2e4b@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/56ca936d2e4ba17d5da6fbb27743abb7b94c4156
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/xi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/xi/default.nix b/pkgs/applications/editors/xi/default.nix
index 165a7910b434..051dee048c21 100644
--- a/pkgs/applications/editors/xi/default.nix
+++ b/pkgs/applications/editors/xi/default.nix
@@ -5,8 +5,8 @@ let
   xi-editor-src = fetchFromGitHub {
     owner = "xi-editor";
     repo = "xi-editor";
-    rev = "420d6e0653e6749bd5c58d2c32e9c88ff5b487a6";
-    sha256 = "1fjq2gp8iyig6flr46vpiikr3jfv4jqb400v98lkhz23g9z4v0vr";
+    rev = "392b778abcade4947fffe8a1507dfb522e578a5c";
+    sha256 = "040nag23fccfk7732vnbpsq1vvvlz82ffyxqj5zlyind430j3nqq";
   };
   callPackage = newScope self;
   self = {
