From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.0.20 -> 5.1.2 (and guest additions)
Date: Fri, 09 Sep 2016 12:59:48 +0000
Message-ID: <17502.c245905621@nixpkgs.nixlore.dev>
In-Reply-To: <17502@nixpkgs.nixlore.dev>
References: <17502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17502#issuecomment-245905621
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build for me. Some problems:
- the configure option `--with-qt4-dir` must be changed to `--with-qt-dir`
- `qt4` must be replaced by `qt5` (maybe `qt5.qtbase`)
- configure complains about missing libXinerama and mesa
