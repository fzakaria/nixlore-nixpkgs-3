From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Wed, 08 Jun 2016 19:03:37 +0000
Message-ID: <15995.c224694625@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-224694625
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh Thank you for the clarification, this is very helpful!

@peti The documentation on this is not exactly stellar, so I am working my way through this issue in a way that may solve the problem not only for me, but for others as well.

> The `terminfo` build does not declare its dependency on `ncurses`, hence the library is not included when `terminfo` is built.

Can I read from this that you have a rough idea how this issue can be solved on `terminfo` side?
