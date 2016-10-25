From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atftpd: various improvements
Date: Tue, 25 Oct 2016 18:37:00 +0000
Message-ID: <19624.c256131880@nixpkgs.nixlore.dev>
In-Reply-To: <19624@nixpkgs.nixlore.dev>
References: <19624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19624#issuecomment-256131880
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bjørn Forsman notifications@github.com writes:

> - Add extraOptions option, to pass arbitrary command line options to
>   atftp. Especially useful to specify which address to bind to
>   (--bind-addres ...).

That is okay, but why don't you just add `listenAddress` option or
something. I'd think that would be a pretty common use case.
