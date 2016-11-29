From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp doesn't build on Darwin
Date: Tue, 29 Nov 2016 21:55:28 +0000
Message-ID: <20062.c263712040@nixpkgs.nixlore.dev>
In-Reply-To: <20062@nixpkgs.nixlore.dev>
References: <20062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20062#issuecomment-263712040
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maintainers: @7c6f434c @tohl – if you have no idea what to do about it, I suggest
> to switch clisp.meta.platform = platforms.linux;.

The last change switched platforms from linux to unix and tried to fix
it on darwin.

commit 6f7504d45062fea895cb5eeee68c4e60df2da1e7
Author: Mike Sperber <sperber@deinprogramm.de>
Date:   Sun Oct 23 16:10:31 2016 +0200

I don't know if it was successful.  Maybe Mike Sperber could shed some
light on this?  I don't have a darwin machine available.
