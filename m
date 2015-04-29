From: "Bram Duvigneau" <bram@bramd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Document the brltty servicve in release notes
Date: Wed, 29 Apr 2015 21:14:15 +0000
Message-ID: <7636.patch.e37dbea9423c@nixpkgs.nixlore.dev>
In-Reply-To: <7636@nixpkgs.nixlore.dev>
References: <7636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7636/commits/e37dbea9423cc65f6edae362fb7043f50cf27373
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-unstable.xml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-unstable.xml b/nixos/doc/manual/release-notes/rl-unstable.xml
index cdbd074e7828..6b2cf55bb8d3 100644
--- a/nixos/doc/manual/release-notes/rl-unstable.xml
+++ b/nixos/doc/manual/release-notes/rl-unstable.xml
@@ -15,9 +15,9 @@
 
 <para>Following new services were added since the last release:
 
-<!--<itemizedlist>
-
-</itemizedlist>-->
+<itemizedlist>
+<listitem><para><literal>brltty</literal></para></listitem>
+</itemizedlist>
 </para>
 
 <para>When upgrading from a previous release, please be aware of the
