From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Wed, 12 Feb 2020 11:01:34 +0000
Message-ID: <53111.c585151915@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-585151915
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that gnome-weather has an icon in my WM (Awesome). However, as @nalck has said, there are issues with the usage of `gapplication launch` - I experience it with Gnome Weather. I guess `gapplication launch` is especially problematic if the DE is _not_ Gnome.

I'm ccing @lethalman @hedning @worldofpeace as the Gnome packageset maintainers who may be interested in solving this.
