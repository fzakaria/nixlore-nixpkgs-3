From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Travis-CI generates false-positives for Haskell packages
Date: Fri, 10 Apr 2015 09:04:53 +0000
Message-ID: <7304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7304
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch from https://github.com/NixOS/nixpkgs/pull/7288 was reported as testing [_successful_](https://travis-ci.org/NixOS/nixpkgs/builds/57797085), but in fact no test build was ever run -- and if it had been, it would have failed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7304
