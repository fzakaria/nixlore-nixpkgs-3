From: "FlashKorten" <FlashKorten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] at: upgrade to 3.1.14 - seems to solve problem with kernel > 3.5
Date: Sun, 27 Jul 2014 19:11:47 +0000
Message-ID: <3390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3390
X-GitHub-Login: FlashKorten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'atd' in release-14.04 doesn't work on my system, since executing scheduled programs kills the daemon (same behaviour as described in here: https://lkml.org/lkml/2012/10/12/388).

I upgraded the at package from 3.1.12 to the newest version I could find (3.1.14) and the problem seems to go away - 'at' now works like a charm. 

Kind regards,
FlashKorten

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3390
base-commit: 3447b018c23e2e7cc3f9decb3e9cfde4228c2b46
