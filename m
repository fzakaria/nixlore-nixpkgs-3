From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb: 3.2.9 -> 3.4.4
Date: Sun, 11 Jun 2017 13:04:19 +0000
Message-ID: <26517.patch.a970598cb0ab@nixpkgs.nixlore.dev>
In-Reply-To: <26517@nixpkgs.nixlore.dev>
References: <26517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26517/commits/a970598cb0ab873a39df88db6033d26f85e6f0fe
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/mongodb/default.nix b/pkgs/servers/nosql/mongodb/default.nix
index ee373878cb62..46a90cf25092 100644
--- a/pkgs/servers/nosql/mongodb/default.nix
+++ b/pkgs/servers/nosql/mongodb/default.nix
@@ -7,7 +7,7 @@
 
 with stdenv.lib;
 
-let version = "3.2.9";
+let version = "3.4.4";
     system-libraries = [
       "pcre"
       #"asio" -- XXX use package?
