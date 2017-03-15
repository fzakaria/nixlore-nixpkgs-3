From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] travis: send emails iff commit caused the build to start failing
Date: Wed, 15 Mar 2017 01:42:07 +0000
Message-ID: <23905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23905
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This setting should ensure that email notifications are sent
*only* when the commit caused the build to start failing.  That
is, no more "the build is still failing" spam.

As an alternative we could consider disabling email
notifications outright and possibly enable IRC notifications
instead.

I believe this fixes https://github.com/NixOS/nixpkgs/issues/23887

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23905
base-commit: f5ccf24028982048f7ca55581435944494653a4a
