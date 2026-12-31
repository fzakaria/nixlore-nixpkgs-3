From: "nulvox" <38874956+nulvox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: document msi-ec fan speed reporting change
Date: Thu, 31 Dec 2026 07:32:04 +0000
Message-ID: <609733.patch.df95c769b29b@nixpkgs.nixlore.dev>
In-Reply-To: <609733@nixpkgs.nixlore.dev>
References: <609733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609733/commits/df95c769b29bfd269632b2051fa6caf4c1896231
X-GitHub-Login: nulvox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6089ab7701dc..5e28474ff09d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -133,6 +133,8 @@
   The GNOME Shell extension requires GNOME Shell 51.
   On first start, the daemon offers to migrate the existing history to one of the new storage backends (text or SQLite, optionally encrypted); declining the dialog keeps the current format.
 
+- The `cpu/realtime_fan_speed` and `gpu/realtime_fan_speed` sysfs attributes of `msi-ec` now report estimated RPM instead of raw EC fan references.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
