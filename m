From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] errbot-plugin-githubhook: bump
Date: Wed, 23 Nov 2016 17:18:00 +0000
Message-ID: <20659.patch.dfe460a566f8@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/dfe460a566f807a06b991e367636ca87643eaa74
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/errbot/plugins/githubhook.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/errbot/plugins/githubhook.nix b/pkgs/applications/networking/errbot/plugins/githubhook.nix
index bac90471341f..62ed758d44c7 100644
--- a/pkgs/applications/networking/errbot/plugins/githubhook.nix
+++ b/pkgs/applications/networking/errbot/plugins/githubhook.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "errbot-plugin-githubhook-${version}";
-  version = "2016-09-06";
+  version = "2016-09-22";
 
   src = fetchFromGitHub {
     owner = "mayflower";
     repo = "err-githubhook";
-    rev = "cc62f7f55942d3023ec960689fd1aab7ed0dde3a";
-    sha256 = "0imwsa2aab7abx9vn0p8mzrsbgydhljkk7491d66lms6lyf7h7lj";
+    rev = "62002e3a5cda408f164146b281ad433707764aa4";
+    sha256 = "0as0dc3kbvav2xglzhp595qc2nfm4l2rkgh31kjvzxrj7inns4p9";
   };
 
   dontBuild = true;
