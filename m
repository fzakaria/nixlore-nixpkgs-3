From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add bqv
Date: Mon, 06 Apr 2020 13:18:26 +0000
Message-ID: <84466.patch.f93e3ee28119@nixpkgs.nixlore.dev>
In-Reply-To: <84466@nixpkgs.nixlore.dev>
References: <84466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84466/commits/f93e3ee28119e9f33f66298b7f9b185628577ee8
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3551ef849ed0..a780e246515f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1067,6 +1067,12 @@
     githubId = 3465841;
     name = "Boris Sukholitko";
   };
+  bqv = {
+    email = "nixpkgs@fron.io";
+    github = "bqv";
+    githubId = 822863;
+    name = "Tony Olagbaiye";
+  };
   bradediger = {
     email = "brad@bradediger.com";
     github = "bradediger";
