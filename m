From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Mon, 16 Jul 2018 22:44:34 +0000
Message-ID: <43627.c405404004@nixpkgs.nixlore.dev>
In-Reply-To: <43627@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#issuecomment-405404004
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this override necessary? I can instantiate `glib` without it.

Oops, right, that's because `glib` has `doCheck` set to `true` by default in my branch and I have not upstreamed those patches yet.

I tried to split stuff into bite-sized pieces, but failed in this instance.

Then, the logical way to proceed is to close this PR and to postpone this discussion till I get those patches ready then.
