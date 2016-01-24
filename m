From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hg-crecord: switch to same revision, but fetched properly using fetchhg
Date: Sun, 24 Jan 2016 15:06:32 +0000
Message-ID: <12593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12593
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was previously just fetching the bitbucket-generated tarball of this revision, but
this was vulnerable to breakage when bitbucket made micro-changes to the tarball
generation, causing the file hash to change. This should make mercurial-full buildable
again.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12593
base-commit: 62232466e5e5a626701369dcb21ecf76f68cfb6c
