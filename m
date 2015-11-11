From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Backport steam chrootenv improvements
Date: Wed, 11 Nov 2015 12:13:10 +0000
Message-ID: <10966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10966
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal for me was actually just to backport ef5c05234569d984d24244a2d885a2744be59e26 ("fhs-env: symlink /usr/lib to libs for the main architecture"), but due to dependencies on several steam commits in master, I ended up with this PR.

I have build tested with nox-review, but not run-tested. I have no idea if these steam changes are stable enough for the release-15.09 branch. Hopefully some steam users can give some feedback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10966
base-commit: 45128deb40788b95a58f3c34bd1ed9829a9ba95e
