From: "Benjamin Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gemfile fix for vagrant
Date: Thu, 22 Mar 2018 06:57:33 +0000
Message-ID: <37611.patch.9ca9a9e5b12a@nixpkgs.nixlore.dev>
In-Reply-To: <37611@nixpkgs.nixlore.dev>
References: <37611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37611/commits/9ca9a9e5b12a821a3a071f9f53c0e6f6d4e2e4b4
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vagrant/Gemfile.lock | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/vagrant/Gemfile.lock b/pkgs/development/tools/vagrant/Gemfile.lock
index 2c63b57443ad..8ad69cbf9618 100644
--- a/pkgs/development/tools/vagrant/Gemfile.lock
+++ b/pkgs/development/tools/vagrant/Gemfile.lock
@@ -146,4 +146,4 @@ DEPENDENCIES
   webmock (~> 2.3.1)
 
 BUNDLED WITH
-   1.14.6
+   1.16.1
