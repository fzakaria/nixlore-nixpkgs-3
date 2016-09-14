From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pcre2: 10.21 -> 10.22
Date: Wed, 14 Sep 2016 15:27:30 +0000
Message-ID: <18585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18585
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

maintenance.

passed internal tests.
added outputs following pcre's example.
Tested fish to execute and verified in it's build logs it finds pcre2-config but nothing else apart from that.
Tested ponyc to build.
Fixed up julia but couldn't finish the build since the tests required too much RAM... Made it past the regex tests so it should be fine :D @FRidh @7c6f434c

Note: emacs users will need to adjust\fix the julia and pcre2el modes if they're pulling them off melpa.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18585
base-commit: 3ed019123edf43a3472fecbd675e1c56dbf77b9d
