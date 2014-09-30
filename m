From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: floppyd.c fatal error
Date: Tue, 30 Sep 2014 10:36:26 +0000
Message-ID: <4332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4332
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`floppyd.c` from mtools fails to build. Log could be found at http://lpaste.net/111847 (though it is not a 1st run)
error message says:

```
floppyd.c:44:22: fatal error: X11/Xlib.h: No such file or directory
```

I build it on Gentoo:

```
qrilka@qdesktop ~ $ uname -a
Linux qdesktop 3.12.21-gentoo-r1 #1 SMP Mon Sep 22 17:12:35 MSK 2014 x86_64 Intel(R) Core(TM) i5-2300 CPU @ 2.80GHz GenuineIntel GNU/Linux
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4332
