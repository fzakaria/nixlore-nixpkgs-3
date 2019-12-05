From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Remove lots of pygtk using software
Date: Thu, 05 Dec 2019 03:04:10 +0000
Message-ID: <74295.c561946102@nixpkgs.nixlore.dev>
In-Reply-To: <74295@nixpkgs.nixlore.dev>
References: <74295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74295#issuecomment-561946102
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > * pmenu has no activity of a python3 port
> >   https://gitlab.com/o9000/pmenu cc @romildo
> > ```
> 
> I consider [jgmenu](https://jgmenu.github.io/) to be a successor of pmenu, and it is more complete. It has a module based on pmenu. Therefore pmenu can be removed.

Thanks, I've removed it here. I'll assume you'd package that when it's ready.
It would be nice if there was someway to poll cache.nixos.org for a popularity contest on the packages.
