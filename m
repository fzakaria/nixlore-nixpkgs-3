From: "Michael Brantley" <limeytexan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update perl-POE-1.367-pod_linkcheck.patch
Date: Tue, 20 Feb 2018 13:23:05 +0000
Message-ID: <35218.patch.acc20c0548bd@nixpkgs.nixlore.dev>
In-Reply-To: <35218@nixpkgs.nixlore.dev>
References: <35218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35218/commits/acc20c0548bd4f41dc8c65a29b008cf9ce0c5201
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/perl-modules/perl-POE-1.367-pod_linkcheck.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/perl-modules/perl-POE-1.367-pod_linkcheck.patch b/pkgs/development/perl-modules/perl-POE-1.367-pod_linkcheck.patch
index 3e2dc953a86b..e2f604985beb 100644
--- a/pkgs/development/perl-modules/perl-POE-1.367-pod_linkcheck.patch
+++ b/pkgs/development/perl-modules/perl-POE-1.367-pod_linkcheck.patch
@@ -1,5 +1,5 @@
 commit 6d985026
-Author: Michael Brantley <brantley@deshaw.com>
+Author: Michael Brantley <limeytexan@gmail.com>
 Date:   Tue Feb 20 07:12:06 2018 -0500
 
     Update broken Pod links in lib/POE/Filter/HTTPD.pm
