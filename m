From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: wrong compiler?
Date: Mon, 22 Jan 2018 20:10:31 +0000
Message-ID: <34135.c359549414@nixpkgs.nixlore.dev>
In-Reply-To: <34135@nixpkgs.nixlore.dev>
References: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135#issuecomment-359549414
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, current master. Basically, once you have REPL, everything is fine, if you get an error before/without REPL, there are problems. `-L` and `-e` have the same problem.

Edit: loading a file inside REPL works fine, yes.
