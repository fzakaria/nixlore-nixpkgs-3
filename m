From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Mon, 30 Mar 2015 19:26:38 +0000
Message-ID: <6952.c87799428@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-87799428
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

termcap is apparently obsolete, see first line of "man termcap". And apparently ncurses uses terminfo instead of termcap.

http://en.wikipedia.org/wiki/Ncurses#Terminal_database
