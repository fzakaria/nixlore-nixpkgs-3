From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yamdi: new package
Date: Wed, 16 Mar 2016 14:38:44 +0000
Message-ID: <13962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13962
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested only on Darwin, but I'm reasonably confident it should work
everywhere, as it's a very simple package. See [the lone C source
file](https://github.com/ioppermann/yamdi/blob/master/yamdi.c)
for your own review.

I've been browsing through nixpkgs for a while, but this is my first
new package, so style nitpicks are very welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13962
base-commit: a3b6bd1ed674e3ea470cfe414d69bd2da6a258cb
