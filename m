From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE not showing any window borders in 18.03
Date: Tue, 01 May 2018 15:15:27 +0000
Message-ID: <38870.c385696521@nixpkgs.nixlore.dev>
In-Reply-To: <38870@nixpkgs.nixlore.dev>
References: <38870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38870#issuecomment-385696521
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now getting the issue, with the same error as chreekat (kwin_x11[1364]: segfault at 4 ip 00007f414ff1ca98 sp 00007ffd5e041820 error 4 in libxkbcommon.so.0.0.0[7f414ff00000+3e000]). Similarly affecting old generations. Have cleared out ~/.config, ~/.kde /var, /tmp
Have attempted to clear out most qt-using packages from user environment. Currently the only version from 5.10.1 is the phonon backend using 5.6 on my most recent generation
```
00:00.0 Host bridge: Intel Corporation Xeon E3-1200 v6/7th Gen Core Processor Host Bridge/DRAM Registers (rev 02)
00:02.0 VGA compatible controller: Intel Corporation HD Graphics 620 (rev 02)
```
