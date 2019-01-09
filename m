From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] fix hashes
Date: Wed, 09 Jan 2019 07:45:38 +0000
Message-ID: <53691.patch.ec69a8b0999f@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/ec69a8b0999f406a37ec670375d8b1422be3736b
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/continuous-integration/concourse/deps.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/deps.nix b/pkgs/development/tools/continuous-integration/concourse/deps.nix
index 9bc99351938c..c42891e052e1 100644
--- a/pkgs/development/tools/continuous-integration/concourse/deps.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/deps.nix
@@ -1857,7 +1857,7 @@
       type = "git";
       url = "https://github.com/mattbaird/elastigo";
       rev = "2fe47fd29e4b";
-      sha256 = "049gq6qindnah2cl7x19vxcmhngp1d7az696d9frh2lyd0m447w2";
+      sha256 = "01dy7ab531hvpg2izj4cbl7438n0pgpb27plwrka9n8lqlhcm3ln";
     };
   }
 
