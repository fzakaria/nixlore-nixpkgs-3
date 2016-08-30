From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Tue, 30 Aug 2016 19:40:47 +0000
Message-ID: <17902.c243555169@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-243555169
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp I'd open a new ticket that 10.9 isn't supported anymore, to see if there's enough interest in reviving support for it. The commit that broke you is probably https://github.com/NixOS/nixpkgs/commit/948b7f23bbc42a87e66a473c5c4543cfa5a03da7, and note the commit message. Basically I don't really know how to handle something like this: I get almost no help on maintaining the stdenv (partially because nobody knows how to and it's not very documented) but with very limited time, I don't want to keep maintaining support for operating system versions I can't test and that are pretty unlikely to be used (Mac users are generally quick adopters of new OS versions). I'm not saying that you have to step up and help fix the stdenv but if you can open a ticket so we can figure out how many people are affected by us dropping 10.9 support, that'll help me prioritize my efforts. Of course, you stepping up and fixing it yourself would be even better 😄
