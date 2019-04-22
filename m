From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom on Pantheon: can't delete file
Date: Mon, 22 Apr 2019 02:40:11 +0000
Message-ID: <60000.c485307568@nixpkgs.nixlore.dev>
In-Reply-To: <60000@nixpkgs.nixlore.dev>
References: <60000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60000#issuecomment-485307568
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that these specific conditions need to be met to see that error message
* https://github.com/atom/atom/issues/17452#issuecomment-409518547

Very confusing error message as that tool is now long gone.

Glazed the thread and saw someone doing
```
export ELECTRON_TRASH=gio
```
so you can still delete things.

But this is an actual bug in atom.
