From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable tests for Julia 0.3.X
Date: Mon, 19 Jan 2015 16:56:50 +0000
Message-ID: <5853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5853
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was mentioned in PR #5842 that Julia's testsuite fails under nixpkgs.

This PR enables the testsuite for Julia 0.3.X to demonstrate that it
works.

Since Julia is numerical software, I think it is a great idea to
merge this current PR so that Julia will always be tested in the
future.

I was unable to get the tests to pass on the 0.2.X branch.  However,
this branch is dead (its latest commit was Aug 8) and will receive
no more releases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5853
base-commit: 78c5ebbce68d22b7212ba805dacc8b8ce95e8c5a
