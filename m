From: "rix0rrr" <rix0rrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make dmd build on OS X 10.9
Date: Mon, 22 Dec 2014 19:41:29 +0000
Message-ID: <5439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5439
X-GitHub-Login: rix0rrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace explicit reference to 'g++' with the $CXX variable.
- Don't try to compile for 10.3 (rpath reference doesn't work there),
  but instead just target current OS X version.
- Don't explicitly copy from 'linux' build path, but whatever's there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5439
base-commit: a8e33da2dd6181e54445ef73bcb039f09c64a9d6
