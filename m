From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: make fstab owner/user/users mount options assert setuid mount/umount
Date: Tue, 22 Sep 2015 05:59:24 +0000
Message-ID: <9998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9998
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, the fstab flags will be present, but the mounting abilities
won't be granted to non-root users.  Fixes #9848.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9998
base-commit: 2a574cb526a6f4daf750b914d4469092d7a6c3e4
