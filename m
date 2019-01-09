From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/33] fix sha for sonde-go
Date: Wed, 09 Jan 2019 07:45:21 +0000
Message-ID: <53691.patch.394e98b313f6@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/394e98b313f63df7bed8804b1fdbc00a31dce98a
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse/garden-runc/grootfs/deps.nix                      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix
index 54c00d1fc475..943beb6fc5ee 100644
--- a/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix
@@ -77,7 +77,7 @@
       type = "git";
       url = "https://github.com/cloudfoundry/sonde-go";
       rev = "b33733203bb4";
-      sha256 = "1p1rw3h0pqf408kaknm0mi0xn7wzqi399mfwj419vz8n8wjy7nq1";
+      sha256 = "0bdc33rch278vc0b54mrm4nhh725xjk4c4ckx2hybxg5ljl7i5h4";
     };
   }
 
