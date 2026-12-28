From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openssh: release-notes: add nixpkgs note for 26.11
Date: Mon, 28 Dec 2026 20:09:16 +0000
Message-ID: <608642.patch.9df47d48dd68@nixpkgs.nixlore.dev>
In-Reply-To: <608642@nixpkgs.nixlore.dev>
References: <608642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608642/commits/9df47d48dd68773592401821d7519607b2e92ca0
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
