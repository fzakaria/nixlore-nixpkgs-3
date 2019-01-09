From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] fix more hashes
Date: Wed, 09 Jan 2019 07:45:39 +0000
Message-ID: <53691.patch.b74d7d0c6f81@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/b74d7d0c6f81a2f72963a12352f40a692b8a0e56
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/concourse/deps.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/deps.nix b/pkgs/development/tools/continuous-integration/concourse/deps.nix
index c42891e052e1..d484c33a30b0 100644
--- a/pkgs/development/tools/continuous-integration/concourse/deps.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/deps.nix
@@ -2476,8 +2476,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/vbauerster/mpb";
-      rev = "v4.6.1-0.20190319154207-3a6acfe12ac6";
-      sha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
+      rev = "3a6acfe12ac6";
+      sha256 = "03ffjpg5xis0w1bp5mlqvxmr1cbl2gs97j3s71g5klayfrsrr9p6";
     };
   }
 
@@ -2536,8 +2536,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/census-instrumentation/opencensus-go";
-      rev = "v0.18.1-0.20181204023538-aab39bd6a98b";
-      sha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
+      rev = "aab39bd6a98b";
+      sha256 = "1x1ysvpyak1hcmfgvy0mk30g1ammbsmw19c9s0brz5h9wn7m4vva";
     };
   }
 
