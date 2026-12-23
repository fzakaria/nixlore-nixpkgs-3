From: "aidandenlinger" <aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cherrypy: skip flaky test `test_0_Session` on macOS
Date: Wed, 23 Dec 2026 17:19:12 +0000
Message-ID: <606135.r6483771674@nixpkgs.nixlore.dev>
In-Reply-To: <606135@nixpkgs.nixlore.dev>
References: <606135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606135#pullrequestreview-6483771674
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can reproduce the test failure on `master` on my darwin machine, and confirm that this PR allows the cherrypy build to succeed. (Note that I didn't run a *full* nixpkgs-review, I only reviewed `python314Packages.cherrypy`, but dependencies shouldn't matter since this PR only changes tests.)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606135 --package python314Packages.cherrypy`
Commit: `9c81363aadd3d837b2d809be12319a820e09c64d`

---
### `aarch64-darwin`

  ✅ 1 package built:

- python314Packages.cherrypy

Reviewed-by: aidandenlinger <aidandenlinger@users.noreply.github.com>
