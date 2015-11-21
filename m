From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Sat, 21 Nov 2015 12:08:27 +0000
Message-ID: <11079.c158634373@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-158634373
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp 
Reproducing is easy:
- install jack1 instead of jack2
- start up jack (via cli, since qjackctl doesn't work with jack1 either)
- start a (any) program that uses jack
- it will say: cannot connect to jack server.
