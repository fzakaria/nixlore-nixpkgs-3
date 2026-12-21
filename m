From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] doc: update release notes for ocaml builder changes
Date: Mon, 21 Dec 2026 14:41:45 +0000
Message-ID: <605566.patch.17d963bd27c8@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/17d963bd27c863180c3eeb16e25cf2eab7bd8523
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144145.TgrYZ7wNVzg9LaiE0fbXuQ1Ph52v_Z8tr5nFBhYclq8@z>

---
 doc/release-notes/rl-2705.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..8da678f18eea 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -42,6 +42,9 @@
 
 - `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
 
+- `buildDunePackage`, `buildOasisPackage` and `buildTopkgPackage` now enable `__structuredAttrs`.
+  `buildTopkgPackage` no longer allows `strictDeps = true;` to be overridden.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
