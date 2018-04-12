From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: init at 3.0.2816
Date: Thu, 12 Apr 2018 18:19:11 +0000
Message-ID: <38801.c380898562@nixpkgs.nixlore.dev>
In-Reply-To: <38801@nixpkgs.nixlore.dev>
References: <38801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38801#issuecomment-380898562
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak 
> I'm a Wire user and had to use the browser version on NixOS, so i'm very happy about this PR.
Thanks for your contribution!

I actually couldn't believe nix didn't have this package :).

> It would also be cleaner to "compile from source" than extracting the deb file. But i think it's ok for now

I think so too.

> It also builds successfully on my system, but something weird is going on with the text:

Might be missing a dependency. I'm using gnome and it has a similar yet more subtle distortion.
![the](https://user-images.githubusercontent.com/28888242/38696172-65096552-3e5c-11e8-9c0c-b31f0ab37097.png)

There's also stuff like hunspell and emoji support that I didn't bother putting in yet. I think those should be optional.

> Also, i'm not able to login, either with e-mail or username.

I can log in?

Also can you confirm for me if you see any notifications from a sent message?
