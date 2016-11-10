From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 20:12:49 +0000
Message-ID: <16540.c259794939@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-259794939
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope definitely not in stdenv. CoreFoundation is in stdenv.
On Thu, Nov 10, 2016 at 15:10 Matthew Justin Bauer notifications@github.com
wrote:

> ## _@matthewbauer_ commented on this pull request.
> 
> In pkgs/tools/misc/contacts/default.nix
> https://github.com/NixOS/nixpkgs/pull/16540:
> 
> >    '';
> -  NIX_LDFLAGS = " -F${Foundation}/Library/Frameworks/ -F${AddressBook}/Library/Frameworks/";
> 
> There's definitely something weird going on. "Foundation" should be in
> stdenv anyway right?
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16540, or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAAKP3aa7C3kREX_1Qd9ky-PR3qWYVQjks5q83pPgaJpZM4I-sxO
> .
