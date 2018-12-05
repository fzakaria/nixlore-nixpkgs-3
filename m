From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old Julia versions
Date: Wed, 05 Dec 2018 10:39:55 +0000
Message-ID: <51506.c444439994@nixpkgs.nixlore.dev>
In-Reply-To: <51506@nixpkgs.nixlore.dev>
References: <51506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51506#issuecomment-444439994
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia 0.7 is just a compatibility version of 1.0. They released
simultaneously. I need 0.6 for a program I run, but AFAIK that program only
needs ImageMagick.jl, which is only broken on Windows and Mac. Though, does
the Nix package support Mac? ImageMagick.jl is pretty popular.

On Wed, Dec 5, 2018, 4:46 AM markuskowa <notifications@github.com> wrote:

> If 1.0 and 0.7 are so similar is it really necessary to keep julia 0.7?
> Looking ahead to release 18.09: what can we expect in terms of package
> support until February? Is it realistic to make 1.0 the main version until
> then?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/51506#issuecomment-444423485>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AH996Rgv04BSS5iMv4Kg-roh6FRGymXxks5u15XkgaJpZM4ZAj1E>
> .
>
