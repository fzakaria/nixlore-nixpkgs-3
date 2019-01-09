From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmediaart: doesn't build on master
Date: Wed, 09 Jan 2019 21:45:28 +0000
Message-ID: <53701.c452879883@nixpkgs.nixlore.dev>
In-Reply-To: <53701@nixpkgs.nixlore.dev>
References: <53701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53701#issuecomment-452879883
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that fixes the problem.

Though glib is a pretty big rebuild, so not sure if we want to apply a stop gap to libmediaart on master too? (as this blocks nixos-unstable due to gnome-music).
