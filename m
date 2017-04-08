From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome 3.22
Date: Sat, 08 Apr 2017 01:58:09 +0000
Message-ID: <17982.c292687313@nixpkgs.nixlore.dev>
In-Reply-To: <17982@nixpkgs.nixlore.dev>
References: <17982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17982#issuecomment-292687313
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you are correct.

I assumed that version number was correct because of some issues I was having: I cannot add an input method (and the `setxkbmap` line in my `~/.xprofile` gets overridden), and there is no way to log out (end the X session) instead of shutting down (probably due to a very minimal default configuration, but I would still consider this a bug).

I'll probably stick with Plasma5 anyway, but I would be happy to test any changes in the GNOME 3 package.
