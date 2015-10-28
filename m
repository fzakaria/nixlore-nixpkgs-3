From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audiofile vulnerable to CVE-2015-7747
Date: Wed, 28 Oct 2015 21:40:35 +0000
Message-ID: <10678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10678
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is [some discussion at the Ubuntu bug](https://bugs.launchpad.net/ubuntu/+source/audiofile/+bug/1502721).

I think the fix is https://github.com/mpruett/audiofile/pull/25, but there was [some confusion](https://bugzilla.redhat.com/show_bug.cgi?id=CVE-2015-7747) about whether that fixed the problem, so it might be worth a careful look.

With any luck I'll have time to look at this in a few hours, but if anyone else wants to take this, comment here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10678
