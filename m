From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add nvidia-smi tool and fix an embarrassing bug in a previous pull request of mine
Date: Sun, 21 Jul 2013 17:37:21 +0000
Message-ID: <774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/774
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia-smi is nice because it's command line. It's already in the tarball for ages, no idea why we never installed it. :)

Also, yes indeed in my previous perf fix I forgot that -f must be in [ ] and didn't test properly that it still works (it did still build, but that's just because bash ignores such errors).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/774
base-commit: 7eea045b28bbf95e3814df4792402b62be3ee0e9
