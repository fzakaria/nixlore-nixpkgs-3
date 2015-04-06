From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] slic3r: update 1.2.1 -> 1.2.6
Date: Mon, 06 Apr 2015 14:33:00 +0000
Message-ID: <7209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7209
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: http://slic3r.org/releases/1.2.6

Slic3r needs additional dependency, 'threads'. Add it.

In addition to bug fixes and some new features, this update stops Slic3r
from printing this on startup:

  `Running Slic3r under Perl >= 5.16 is not supported nor recommended`

We don't have perl < 5.16 anymore, so we better update slic3r.

I guess this should be cherry-picked to release-14.12 too?

CC @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7209
base-commit: bed68ea21ea090791a247155f689bab9f7a0c6c8
