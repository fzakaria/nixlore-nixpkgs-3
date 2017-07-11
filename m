From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When to rebase, and when not to?
Date: Tue, 11 Jul 2017 08:57:11 +0000
Message-ID: <27298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27298
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a nixpkgs branch where I have made a series of commits to upgrade Pharo from version 5 to version 6 (#26924). Is it possible to merge this branch directly onto master or does it need to be rebased first?

I am reluctant to rebase because this is a [public branch](http://www.mail-archive.com/dri-devel@lists.sourceforge.net/msg39091.html) in the sense that I have published it in the open and made it available for other people to merge. If I rebase the branch then I run the risk of creating tricky conflicts for anybody else who has merged this branch (and indeed for myself on other branches where I have merged this change.)

Generally looking for a Git workflow that allows me to merge topic branches before they have landed on master, and without getting burned by rebases rewriting the commit IDs after I have already merged.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27298
