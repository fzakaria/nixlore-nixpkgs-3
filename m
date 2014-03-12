From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package sqliteman
Date: Wed, 12 Mar 2014 14:38:49 +0000
Message-ID: <1859.c37415619@nixpkgs.nixlore.dev>
In-Reply-To: <1859@nixpkgs.nixlore.dev>
References: <1859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1859#issuecomment-37415619
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Ah, yes, I wasn't sure about that. Seems like sqliteman is designed to run even in this limited mode when sqlite3 isn't installed -- e.g. I can open and browse a SQLite file. So by not including sqlite as a dependency, it allows the user to use sqliteman in this mode.

Might be over-thinking this though! I don't know what's idiomatic.
