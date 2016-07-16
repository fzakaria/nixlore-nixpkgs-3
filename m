From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.16 -> 1.8.17p1
Date: Sat, 16 Jul 2016 22:32:22 +0000
Message-ID: <17024.c233154447@nixpkgs.nixlore.dev>
In-Reply-To: <17024@nixpkgs.nixlore.dev>
References: <17024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17024#issuecomment-233154447
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://www.sudo.ws/stable.html#1.8.17p1:
```
Fixed a bug introduced in 1.8.17 where the user's groups were not set on systems that don't use PAM.
https://bugzilla.sudo.ws/show_bug.cgi?id=749
```
Built locally, works fine. Travis' failure seems to be due to mysqlworkbench not compiling.

https://reviewable.io/lgtm.png

---

Reviewed 1 of 1 files at r1.
Review status: all files reviewed at latest revision, all discussions resolved, some commit checks failed.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17024#-:-KMpnJ_wYHVuBtgXSVSV:1977373167)_
