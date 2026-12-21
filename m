From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] doc/release-notes: add fleet 5.x breaking changes
Date: Mon, 21 Dec 2026 00:56:47 +0000
Message-ID: <605289.patch.1fb86c666c23@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289/commits/1fb86c666c23fc6cac921f7ec02ec5c83425aa13
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221005647.91WkH3xElizveIEeQPzoTygGz7K3R8cKBQJI_bMHb3g@z>

Assisted-by: Antigravity (Gemini)
---
 doc/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bc2195741435..f90172e817c2 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -99,6 +99,10 @@
 - `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
   See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
 
+- `fleet` and `fleetctl` have been updated to version 5, which contains breaking changes.
+  Upgrade existing servers to Fleet 4.95.0 or later before upgrading to 5.x.
+  See the [upstream upgrade guide](https://fleetdm.com/guides/upgrade-to-fleet-5) and [5.0.0 release notes](https://fleetdm.com/releases/fleet-5-0-0#before-you-upgrade) for details.
+
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
