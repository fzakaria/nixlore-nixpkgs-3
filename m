From: "nulvox" <38874956+nulvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: document msi-ec fan speed reporting change
Date: Thu, 31 Dec 2026 07:32:04 +0000
Message-ID: <609733.patch.cbf8a41b50cf@nixpkgs.nixlore.dev>
In-Reply-To: <609733@nixpkgs.nixlore.dev>
References: <609733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609733/commits/cbf8a41b50cfd6af3d6f627b199cd0f598b55023
X-GitHub-Login: nulvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6089ab7701dc..bc204cbb6dd7 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -154,6 +154,8 @@
 
 - `renode-bin` and `renode-unstable-bin` have been removed. Use `renode` and `renode-unstable`, which are built from source and also support `aarch64-linux`. The old names are deprecated aliases.
 
+- `msi-ec` now exposes an estimated RPM value rather than a raw EC reference value reading in sysfs. 
+
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
