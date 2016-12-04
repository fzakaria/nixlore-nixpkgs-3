From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] torsocks update & improvements
Date: Sun, 04 Dec 2016 18:06:37 +0000
Message-ID: <20902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20902
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will squash before merge, but this changes a few things so perhaps somebody cares/wants to comment, so I thought it prudent to PR first.

Tested with
```
. torsocks on
surf check.torproject.org
```
(with tor running)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20902
base-commit: 54cea02d907571e322a21a21f1e6ce0433520e10
