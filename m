From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Please test if you use PPP: Update to 2.4.7.
Date: Sun, 08 Feb 2015 01:49:25 +0000
Message-ID: <6224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6224
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have ppp, so if someone else could test this, that would be helpful :-)  If I don't hear back in a week or so, I'll just merge it.

Fixes CVE-2014-3158.

Also remove postPatch and postInstall that don't seem to be needed (any
more?).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6224
base-commit: 7a6af47cca7000d766873900efc211169d83b101
