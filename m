From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upower -d reporting 0% battery
Date: Tue, 10 Jun 2014 12:36:37 +0000
Message-ID: <2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2884
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens to me: https://bugs.freedesktop.org/show_bug.cgi?id=71874

I'm not sure it's the same bug, but it says that upowerd 0.9.23 on fedora has a backported patch. On Ubuntu I never had it happen. Could it be our upower is missing the patch?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2884
