From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grsecurity: drop support on 16.03
Date: Mon, 25 Jul 2016 17:38:17 +0000
Message-ID: <17255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17255
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to provide reasonable support for grsecurity on the 16.03 release branch.  Mark as broken to more accurately reflect the current state of affairs (and to dissuade use of old and potentially vulnerable code).  Also disable the grsecurity test.

If sombody wishes to maintain grsecurity on 16.03, please revert this commit.

Closes #17061

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17255
base-commit: ba40b32de2a46bba836fe6aa6bb2128f3f8d03ad
