From: =?utf-8?q?Uro=C5=A1_Hercog?= <uros@hercog.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat(nixos/maintainers): add myself under maintainers
Date: Fri, 19 Jul 2019 11:33:53 +0000
Message-ID: <65072.patch.70f9b6351197@nixpkgs.nixlore.dev>
In-Reply-To: <65072@nixpkgs.nixlore.dev>
References: <65072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65072/commits/70f9b6351197f2dec17a5d4a65945512ed7d3e2c
X-GitHub-Login: uroshercog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR lists myself under maintainers so that I can reference myself
when building new packages.
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 73858c179b79..e41548aa3820 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5151,6 +5151,11 @@
     github = "uri-canva";
     name = "Uri Baghin";
   };
+  uroshercog = {
+    email = "uros.hercog@gmail.com";
+    github = "uroshercog";
+    name = "Uroš Hercog";
+  };
   uskudnik = {
     email = "urban.skudnik@gmail.com";
     github = "uskudnik";
