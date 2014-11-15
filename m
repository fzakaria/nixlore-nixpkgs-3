From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stage-1: fix hibernation for device node symlinks
Date: Sat, 15 Nov 2014 18:46:44 +0000
Message-ID: <4995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4995
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix hibernation for swap devices like "/dev/disk/by-uuid/blah-blah". Tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4995
base-commit: dc626a9f5cbaffcc74fb7dd8b46675ad99abad81
