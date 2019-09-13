From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove newline in PS1
Date: Fri, 13 Sep 2019 17:40:46 +0000
Message-ID: <68599.c531327901@nixpkgs.nixlore.dev>
In-Reply-To: <68599@nixpkgs.nixlore.dev>
References: <68599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68599#issuecomment-531327901
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A non-newline-terminated command _does_ mess up the prompt if the prompt doesn't start with a newline. To see what I mean, try `printf " %.0s" $(seq $((COLUMNS - 5 )))`, and compare behaviour afterwards with a newline in the prompt and without.

I think i would be nice to do it similarly to Ubuntu (if they actually have a way and I'm not just making things up) but the same applies:

> It doesn't mess anything up at all, just looks different.

This is just a choice but I believe it is better to do what is "expected".
