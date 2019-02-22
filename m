From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fondo, notes-up: init
Date: Fri, 22 Feb 2019 18:48:21 +0000
Message-ID: <56172.c466504300@nixpkgs.nixlore.dev>
In-Reply-To: <56172@nixpkgs.nixlore.dev>
References: <56172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56172#issuecomment-466504300
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for hijacking this a bit, but just FYI for anyone with this sort of issue:
> 
> Simply adding `pantheon.contractor.enable = true;` seems to have done the trick, no more crashing and doesn't seem to be intrusive or require full buy-in. But I wouldn't expect too much re:functionality since it likely is meant for other components too. Anyway, thanks!

No hijack done :smile: this should work wherever by default https://github.com/NixOS/nixpkgs/pull/56172/commits/366945ac37981b2aa9a4765544a79b99a5d6869c
