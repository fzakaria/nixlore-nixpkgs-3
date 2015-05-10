From: "Linus Arver" <linusarver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: language-support: fix typo
Date: Sun, 10 May 2015 22:30:48 +0000
Message-ID: <7799.patch.62ad22b8aed8@nixpkgs.nixlore.dev>
In-Reply-To: <7799@nixpkgs.nixlore.dev>
References: <7799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7799/commits/62ad22b8aed863aa261f26a017b07db04f669069
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/language-support.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/language-support.xml b/doc/language-support.xml
index 4fd704319505..87f500a491ba 100644
--- a/doc/language-support.xml
+++ b/doc/language-support.xml
@@ -624,7 +624,7 @@ $ cat > Gemfile
 source 'https://rubygems.org'
 gem 'sensu'
 $ bundler package --path /tmp/vendor/bundle
-$ $(nix-build '&nixpkgs>' -A bundix)/bin/bundix
+$ $(nix-build '<nixpkgs>' -A bundix)/bin/bundix
 $ cat > default.nix
 { lib, bundlerEnv, ruby }:
 
