From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bump Docker to v0.9.1. Tested pulling, committing, pushing.
Date: Mon, 07 Apr 2014 05:42:13 +0000
Message-ID: <2155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2155
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker is on Version 0.9.1 now, and I'd like to use it.

I tested this package by pulling an image, ssh-ing into it, installing a bunch of stuff, starting a web server, curl-ing it, exiting, committing it, and pushing it, as in [this tutorial](https://www.openshift.com/blogs/day-21-docker-the-missing-tutorial).

What do you think about merging this? Is this the right destination branch?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2155
base-commit: 1ccb3c07316084983a34507e8324df1a5c4c4bd4
