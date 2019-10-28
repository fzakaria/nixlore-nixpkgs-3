From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos manual: refer to nix and nixpkgs manuals
Date: Mon, 28 Oct 2019 11:15:06 +0000
Message-ID: <72157.patch.bf9b761b295f@nixpkgs.nixlore.dev>
In-Reply-To: <72157@nixpkgs.nixlore.dev>
References: <72157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72157/commits/bf9b761b295f122de14aa459a64c7bee78d0a274
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/preface.xml | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/preface.xml b/nixos/doc/manual/preface.xml
index e9cb3b08e084..6ac9ae7e7861 100644
--- a/nixos/doc/manual/preface.xml
+++ b/nixos/doc/manual/preface.xml
@@ -5,7 +5,15 @@
  <para>
   This manual describes how to install, use and extend NixOS, a Linux
   distribution based on the purely functional package management system
-  <link xlink:href="https://nixos.org/nix">Nix</link>.
+  <link xlink:href="https://nixos.org/nix">Nix</link>, that is composed
+  using modules and packages defined in the
+  <link xlink:href="https://nixos.org/nixpkgs">Nixpkgs</link> project.
+ </para>
+ <para>
+  Additional information regarding the Nix package manager and the Nixpkgs
+  project can be found in respectively the
+  <link xlink:href="https://nixos.org/nix/manual">Nix manual</link> and the
+  <link xlink:href="https://nixos.org/nixpkgs/manual">Nixpkgs manual</link>.
  </para>
  <para>
   If you encounter problems, please report them on the
