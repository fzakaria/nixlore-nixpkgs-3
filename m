From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: add --enable-symlinks in configure flag
Date: Thu, 30 Jan 2014 07:25:59 +0000
Message-ID: <1633.c33665568@nixpkgs.nixlore.dev>
In-Reply-To: <1633@nixpkgs.nixlore.dev>
References: <1633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1633#issuecomment-33665568
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, everyone agrees that the stdenv-updates branch experiment is something we don't want to repeat ... but how do we deal with this kind of change? A topic branch for this single patch is probably overkill, right? Yet, committing it to master without some prior testing is probably not a good idea either.
