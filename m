From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix ncurses compilation error
Date: Thu, 01 Sep 2016 06:15:38 +0000
Message-ID: <17842.c243986013@nixpkgs.nixlore.dev>
In-Reply-To: <17842@nixpkgs.nixlore.dev>
References: <17842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17842#issuecomment-243986013
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, it fails while building LinBox (`Error installing package linbox-1.3.2.p1`):
```
ERROR: Fflas-Ffpack not found!

Fflas-Ffpack routines are required for this library to compile. Please
make sure they are installed and specify its location with the option
--with-fflas-ffpack=<lib> when running configure.
```
