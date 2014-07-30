From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-wrapper: fix wrapped argv[0] without sed (maybe^_^)
Date: Wed, 30 Jul 2014 17:57:41 +0000
Message-ID: <3407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3407
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack is untested and implements my understanding of aszlig's proposal in 24ef871e6a1c858af3f9984a5b526c83b24520ed, and works as far as pull request #3401 is concerned.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3407
base-commit: e4e5502966636e1752005664c04baa06d13965a1
