From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sun, 03 Apr 2016 03:27:34 +0000
Message-ID: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~**Work in progress, please do not merge yet.**~~

This is an implementation of #14019 fix.

@ttuegel Could you review this PR code?

A few personal concerns:
- ~~Using a systemd unit to generate the cache files doesn't feel right, is there a better way to do that?~~ solved in the second commit
- ~~Having an option (`i18n.inputMethod.package`) just to pass the input method package doesn't feel right.~~ solved by setting `internal = true`

Note: 
- Testing this PR will trigger a quite long rebuild of the gtk+3 package.
- I add commits to keep track of progress, all commits will be merged into one before merging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14417
base-commit: c4ef028d56156f75c8416b2b40affd35cef7e66f
