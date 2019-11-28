From: =?utf-8?q?Marc_Busqu=C3=A9?= <marc@lamarciana.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add waiting-for-dev
Date: Thu, 28 Nov 2019 17:35:56 +0000
Message-ID: <74515.patch.36575c696085@nixpkgs.nixlore.dev>
In-Reply-To: <74515@nixpkgs.nixlore.dev>
References: <74515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74515/commits/36575c696085c9acc7c6ed0a5933f41e42d19cb7
X-GitHub-Login: waiting-for-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6751d00f451a..cc95bf0fc454 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7652,4 +7652,10 @@
     githubId = 50867187;
     name = "Rakesh Gupta";
   };
+  waiting-for-dev = {
+    email = "marc@lamarciana.com";
+    github = "waiting-for-dev";
+    githubId = 52650;
+    name = "Marc Busqué";
+  };
 }
