From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] travis-ci improvements
Date: Mon, 15 Feb 2016 12:32:28 +0000
Message-ID: <13006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13006
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] use `travis_wait` function to hide output. Otherwise we reach 4MB log size limit.
- [x] reenable tarball check (now that we have enough memory)
- [ ] check PR against the commit in latest channel for the branch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13006
base-commit: 18079991068175c5989e8ea6a321060d1a42889b
