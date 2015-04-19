From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cuetools: 1.3.1 -> 2014-11-30
Date: Sun, 19 Apr 2015 10:17:58 +0000
Message-ID: <7462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7462
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Uses latest git master for an automake fix that isn't in the tagged `1.4.0' release
- Fix autoreconf
- Add support for cuetag.sh

An automake fix was commited right after 1.4.0 was tagged and that was over a year ago, so I used the latest commit which only changes automake and cuetag.sh.  I opened an issue so whenever a new release is tagged we can stop using the git revision.
https://github.com/svend/cuetools/issues/23

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7462
base-commit: 69777a7cb48eddc21363f40372c4c87a12a7ddf3
