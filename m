From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing vim breaks gvim and xxd symlinks
Date: Sun, 30 Jan 2022 00:49:02 +0000
Message-ID: <25970.c1025017568@nixpkgs.nixlore.dev>
In-Reply-To: <25970@nixpkgs.nixlore.dev>
References: <25970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25970#issuecomment-1025017568
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not ideal, but as a bit of a workaround:
> 
> `alias vimdiff='vim -d'` `alias gvim='vim -g'` `alias gvimdiff='vim -g -d'`
> 
> Not sure if there's a similar flag to make vim act like `xxd`, though.

`xxd` is a program that ships with `vim` and was previously not being exposed and wasn't working. It is working now as I mentioned in the comment from 2020/02/28.
As for the aliases, I mentioned in the ticket description that that was what I used as a workaround.
