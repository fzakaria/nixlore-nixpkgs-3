From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KGpg does only work when gpg1compat is installed
Date: Sat, 10 Jan 2015 18:47:39 +0000
Message-ID: <5697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5697
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KGpg simply does not work (generating Keys does not work, talking to a keyserver does not work, etc) without gpg1compat. After installing it, it just works.
This makes KGpg simply unusable.

I'd provide the appropriate patches on my own, if you guys can tell me how to do this, as I do not understand the KDE package code at all!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5697
