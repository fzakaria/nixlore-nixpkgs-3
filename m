From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Wed, 29 Jul 2020 16:38:02 +0000
Message-ID: <80198.c665772428@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-665772428
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing a potentially related issue @xeji @Atemu?

When using the default display manager, gpg does launch a X pinentry dialog. If I use `startx` it does use a curses pinentry, and it shouldn't.

I have narrowed it down to `startx`, but I haven't found which environment variable is responsible for this.
