From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] More standard utilities: nmap and util-linux
Date: Tue, 26 Apr 2016 09:01:04 +0000
Message-ID: <14995.patch.3245b195a951@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/3245b195a9513b787006a84a4aa939aca48682fc
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 5cd565b0bd93..b5abd1c59a00 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -147,6 +147,7 @@ in
         libxslt
         mercurial
         ncdu
+        nmap
         openldap
         openssl
         psmisc
@@ -154,6 +155,7 @@ in
         python27Full
         python27Packages.virtualenv
         python3
+        utillinuxCurses
         screen
         sysstat
         tcpdump
