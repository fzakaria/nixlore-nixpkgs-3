From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] also remove unused lockfile
Date: Thu, 04 Feb 2016 14:59:53 +0000
Message-ID: <12818.patch.0076bc736a21@nixpkgs.nixlore.dev>
In-Reply-To: <12818@nixpkgs.nixlore.dev>
References: <12818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12818/commits/0076bc736a21d90a90c4c787b97278844f79e1e1
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/bundler-env/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/bundler-env/default.nix b/pkgs/development/interpreters/ruby/bundler-env/default.nix
index 5fe76927bb91..f633abedb037 100644
--- a/pkgs/development/interpreters/ruby/bundler-env/default.nix
+++ b/pkgs/development/interpreters/ruby/bundler-env/default.nix
@@ -7,7 +7,7 @@
 , tree
 }@defs:
 
-{ name, gemset, lockfile, ruby ? defs.ruby, gemConfig ? defaultGemConfig
+{ name, gemset, ruby ? defs.ruby, gemConfig ? defaultGemConfig
 , postBuild ? null
 , document ? []
 , meta ? {}
