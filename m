From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssh: release-notes: add nixpkgs note for 27.05
Date: Mon, 28 Dec 2026 20:09:15 +0000
Message-ID: <608642.patch.d10a88d43760@nixpkgs.nixlore.dev>
In-Reply-To: <608642@nixpkgs.nixlore.dev>
References: <608642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608642/commits/d10a88d43760572147b2efe473c563d5826c695f
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228200915.Mw6jqIvbYOnEsxs_QLlufK9zKH8zSrXlFL-ehve21kU@z>

---
 doc/release-notes/rl-2705.section.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index ed92d191b638..ba5d5168ccb8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -11,7 +11,9 @@
   Node.js 26 no longer ships Corepack, so `nodejs` no longer provides a `corepack` executable; use the standalone `corepack` package instead.
 - LLVM has been updated from 21 to 23.
   This introduces some backwards‐incompatible changes; see the [upstream release notes](https://releases.llvm.org/) for details.
-
+- OpenSSH has been updated to 10.7p2. This changes the default type of ssh-keygen to P-384, supports hybrid ML-DSA/P-384 certificates,
+  supports the `sk-ecdsa-sha2-nistp384@openssh.com` FIDO2 algorithm for supported security keys, and fixes several bugs.
+  See the [changelog](https://www.openssh.org/txt/release-10.7) for more details about the new features in OpenSSH 10.7.
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-27.05-incompatibilities}
 
