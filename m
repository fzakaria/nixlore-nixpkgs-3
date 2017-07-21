From: "asvyazin" <asvyazin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Fri, 21 Jul 2017 15:20:20 +0000
Message-ID: <15995.c317029973@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-317029973
X-GitHub-Login: asvyazin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `ncurses.lib` doesn't work, I get error `error: attribute 'lib' is missing`. Perhaps you meant `ncurses.dev` and `ncurses.out` (which also do not work).
