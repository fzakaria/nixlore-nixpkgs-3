From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] Useful packages: pv and tree
Date: Tue, 26 Apr 2016 09:00:41 +0000
Message-ID: <14995.patch.b4ddeb6ba7c5@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/b4ddeb6ba7c5a2ec3efa6f90d45cb69b7b6a245d
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 15d42686d791..9bb95dfc8c32 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -149,11 +149,13 @@ in
         openldap
         openssl
         psmisc
+        pv
         python27Full
         python27Packages.virtualenv
         python3
         screen
         tcpdump
+        tree
         vim
         zlib
     ];
