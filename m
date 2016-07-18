From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update .travis.yml
Date: Mon, 18 Jul 2016 20:05:53 +0000
Message-ID: <17075.patch.aeefaa57af62@nixpkgs.nixlore.dev>
In-Reply-To: <17075@nixpkgs.nixlore.dev>
References: <17075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17075/commits/aeefaa57af62bf882d3346b32c0c07d88164c574
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index b77224e0229e..bc991bbf1994 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -24,4 +24,4 @@ git:
 env:
     global:
         - GITHUB_TOKEN=5edaaf1017f691ed34e7f80878f8f5fbd071603f
-        - TMPDIR=/home/travis/tmp/
+        - TMPDIR=$HOME/tmp/
