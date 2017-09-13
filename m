From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytest (pytest_30 and pytest_32) fail to build on Python 3.5
Date: Wed, 13 Sep 2017 07:53:45 +0000
Message-ID: <29301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29301
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current master, trying to build the python package `pytest` fails because of failing tests:

Python 3.5 & pytest_32 (the current default) and pytest_30 fail to build, all other available versions of pytest build fine (it seems that the tests aren't being run at all for those) on Python 3.5.

On Python 3.6 I am able to build all available versions of pytest without any problems.

I have not (extensively) tried to reproduce this for older versions of Python.

* System: NixOS
* Master, on cd286d4d28883ee676815d6f5465432009f66dd4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29301
