From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libunique: Get it to compile with gcc 4.8.
Date: Tue, 02 Jul 2013 05:24:50 +0000
Message-ID: <706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/706
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #704, probably.

Warning: I have not yet tested this exact commit.  I have only verified that the same change off an earlier commit gets libunique to compile, but I have since rebased.  That said, it didn't compile before, so there can't be any harm in this.

I am providing this patch to you under an open source license. Because I have done this work with my own personal resources, the license you receive to my code is from me and not from my employer (Facebook).

Since I'm not sure what licence nixpgs uses, I release all patches attached to this pull request under the CC0 licence; feel free to include them anywhere at all and with any modifications.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/706
base-commit: 73183e5c709d8c2e16ccc9161fe93f6139bedc85
