From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add cross-compilation support for go compiler
Date: Wed, 03 Sep 2014 19:52:25 +0000
Message-ID: <3603.c54355524@nixpkgs.nixlore.dev>
In-Reply-To: <3603@nixpkgs.nixlore.dev>
References: <3603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3603#issuecomment-54355524
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for me, the option could be there, but you can enable it by default.
> 
> I'd also enjoy this go cross compilation.

"default" = Golang used for golang-using packages in NixPkgs. Why should
this have cross compilation (@viric)

Of course, like with pythonFull, many human users will just use
goWithCross in their environment.
