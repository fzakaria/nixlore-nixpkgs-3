From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfce.thunar-archive-plugin: init at 0.3.1
Date: Thu, 24 Sep 2015 02:27:24 +0000
Message-ID: <10029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10029
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `thunar` plugin that adds archive manipulation features to
right click on file/directory menu. It can use either gnome or
kde archive managers. Detection of backend based on
`*.desktop` files mime types.

Should supersede non-functional pre-existing
`xfce.thunar_archive_plugin` (which for some
unknown reason is building the volume manager
plugin).

Also removed `xfce.thunar_archive_plugin` because
superseded.

Tests:
-  When plugin package is installed, the supplementary
  menu entries appear in thunar.
-  Successfully extracted an archive using backend
  `file-roller` through thunar menu entry.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10029
base-commit: 4f798100d82d346c6983c68969cb449ad1c53bac
