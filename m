From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Thu, 20 Jul 2017 16:08:10 +0000
Message-ID: <15995.c316751874@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-316751874
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me too, unfortunately. There has been some change in the `terminfo` lib, which made matters even worse for me. See also: judah/terminfo#15, commercialhaskell/stack#3233, and [this comment](https://github.com/judah/terminfo/commit/02ebf00cb2ab59d7924909306b7a791c7959f703)
