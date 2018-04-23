From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE not showing any window borders in 18.03
Date: Mon, 23 Apr 2018 13:24:07 +0000
Message-ID: <38870.c383573552@nixpkgs.nixlore.dev>
In-Reply-To: <38870@nixpkgs.nixlore.dev>
References: <38870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38870#issuecomment-383573552
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr I removed everything I could find (~/.kde and anything vaguely kde or plasma in ~/.config), and it didn't help. journalctl still says:

> Apr 23 09:12:52 fuzzbomb kernel: kwin_x11[1364]: segfault at 4 ip 00007f414ff1ca98 sp 00007ffd5e041820 error 4 in libxkbcommon.so.0.0.0[7f414ff00000+3e000]
