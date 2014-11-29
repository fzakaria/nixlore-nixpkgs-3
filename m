From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ino: Use picocom rather than minicom
Date: Sat, 29 Nov 2014 18:00:32 +0000
Message-ID: <5178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5178
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this locally, and `ino serial` now works.

In case the PR reviewer wants more evidence, note that the ino source repo
refers to `picocom` but not `minicom`:
- https://github.com/amperka/ino/search?utf8=%E2%9C%93&q=picocom is non-empty
- https://github.com/amperka/ino/search?utf8=%E2%9C%93&q=minicom is empty

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5178
base-commit: 8c766dcc900883206ce79fbddb6498702d04619e
