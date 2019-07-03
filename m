From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.clikit: 0.2.4 -> 0.3.1
Date: Wed, 03 Jul 2019 01:52:06 +0000
Message-ID: <64127.c507906518@nixpkgs.nixlore.dev>
In-Reply-To: <64127@nixpkgs.nixlore.dev>
References: <64127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64127#issuecomment-507906518
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#59506 will fix `python2Packages.poetry`.
Upgrading `cleo` as well as done in [this commit](https://github.com/jbaum98/nixpkgs/commit/28edfd5fc109b74b9a2863d47ff09da74be82ed3) fixes `cleo`.

I'm not sure how to amend this PR to include it. Or should I make a separate PR for `cleo`? Or will the bot eventually get to it?
