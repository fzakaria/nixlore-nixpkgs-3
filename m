From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] openssh: release-notes: add nixpkgs note for 26.11
Date: Thu, 31 Dec 2026 11:25:40 +0000
Message-ID: <609787.patch.0f59f166bb4d@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/0f59f166bb4dbd80c68b53ed8ed38cde04396e9c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112540.tN1EYFZFARs3-Wsvofj3_Bdus65mfulNbtBYKBASslQ@z>

---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6e96ac1d0c23..baa4e92717db 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -33,6 +33,10 @@
 
 - `sing-box` now supports NaïveProxy outbounds.
 
+- OpenSSH has been updated to 10.7p2. This changes the default type of ssh-keygen to P-384, supports hybrid ML-DSA/P-384 certificates,
+  supports the `sk-ecdsa-sha2-nistp384@openssh.com` FIDO2 algorithm for supported security keys, and fixes several bugs.
+  See the [changelog](https://www.openssh.org/txt/release-10.7) for more details about the new features in OpenSSH 10.7.
+
 ## Backward Incompatibilities {#sec-nixpkgs-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
