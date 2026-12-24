From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] selinuxPackages: add secilc
Date: Thu, 24 Dec 2026 02:22:54 +0000
Message-ID: <606748.patch.f17900f8dba9@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/f17900f8dba9cafb6c25eb7b7b189ace71da972d
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022254.hYFUeGzwg3D1HXAguHADtJ_BMkB-gm6cPRGt_hpGufk@z>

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
