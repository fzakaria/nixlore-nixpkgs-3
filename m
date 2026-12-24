From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] selinuxPackages: add secilc
Date: Thu, 24 Dec 2026 03:41:46 +0000
Message-ID: <606769.patch.4dca3f8144d4@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/4dca3f8144d4005f063542c379d39989d57c1cfb
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f17900f8dba9cafb6c25eb7b7b189ace71da972d)
---
 pkgs/os-specific/linux/selinux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/selinux/default.nix b/pkgs/os-specific/linux/selinux/default.nix
index c11cd80b7734..baec0c75fd8e 100644
--- a/pkgs/os-specific/linux/selinux/default.nix
+++ b/pkgs/os-specific/linux/selinux/default.nix
@@ -5,6 +5,7 @@
   libsepol,
   policycoreutils,
   restorecond,
+  secilc,
   selinux-python,
   selinux-refpolicy,
   selinux-sandbox,
