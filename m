From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hledger package does not install man pages or other user documention
Date: Fri, 26 Jan 2018 16:22:38 +0000
Message-ID: <34301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34301
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The hledger package in nixpkgs does not include its man pages or other end-user documentation. You can only get its Hackage documentation. I counted the following missing manpages:

* hledger(1)
* hledger_csv(5)
* hledger_journal(5)
* hledger_timeclock(5)
* hledger_timedot(5)

There is also some other documentation which would be nice to include but is probably not essential. I had a hard time determining from the source how it is generated or installed, though.

Maintainer: @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34301
