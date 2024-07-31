From: "gpayer" <gpayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Wed, 31 Jul 2024 08:54:16 +0000
Message-ID: <78535.c2259998618@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-2259998618
X-GitHub-Login: gpayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that my solution works. So:
> 
>     1. add the printer manually
> 
>     2. grab the generated ppd from /var/lib/cups/ppd

You might already have the correct `ppd` file in this directory, if your printer was online during system startup. In this case no manual adding is necessary. Just copy over the file to your nixos repository.
