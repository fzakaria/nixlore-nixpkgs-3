From: "Raahul-Kumar" <Raahul-Kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current nixos livedvd fails at stage 1 boot
Date: Mon, 03 Nov 2014 00:16:29 +0000
Message-ID: <1737.c61430745@nixpkgs.nixlore.dev>
In-Reply-To: <1737@nixpkgs.nixlore.dev>
References: <1737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1737#issuecomment-61430745
X-GitHub-Login: Raahul-Kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a possible fix which I am testing right now. Apparently passing
nomodeset allows AMD motherboards to boot up.
It did puzzle me why ubuntu worked on this AMD machine but nixos didn't. I
will update with sucess/lack of later today.

Aloha,
RK.

On Sun, Nov 2, 2014 at 11:25 PM, Domen Kožar notifications@github.com
wrote:

> @Raahul-Kumar https://github.com/Raahul-Kumar anything new?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1737#issuecomment-61406350.
