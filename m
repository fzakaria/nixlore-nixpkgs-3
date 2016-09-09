From: "Matt Billenstein" <matt@vazor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb: 3.2.1 -> 3.2.9
Date: Fri, 09 Sep 2016 05:19:29 +0000
Message-ID: <18456.patch.617132b4169e@nixpkgs.nixlore.dev>
In-Reply-To: <18456@nixpkgs.nixlore.dev>
References: <18456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18456/commits/617132b4169e16248d05b0b159072d253047c521
X-GitHub-Login: mattbillenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/mongodb/default.nix b/pkgs/servers/nosql/mongodb/default.nix
index d18de78bdde3..049cc9fd6e59 100644
--- a/pkgs/servers/nosql/mongodb/default.nix
+++ b/pkgs/servers/nosql/mongodb/default.nix
@@ -7,7 +7,7 @@
 
 with stdenv.lib;
 
-let version = "3.2.1";
+let version = "3.2.9";
     system-libraries = [
       "pcre"
       #"asio" -- XXX use package?
