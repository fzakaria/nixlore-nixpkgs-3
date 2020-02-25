From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vde2: fix build with latest openssl
Date: Tue, 25 Feb 2020 10:41:25 +0000
Message-ID: <80986.c590802462@nixpkgs.nixlore.dev>
In-Reply-To: <80986@nixpkgs.nixlore.dev>
References: <80986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80986#issuecomment-590802462
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 15:35 24.02.20, worldofpeace wrote:
> > The project seems to be using wolfssl nowadays:
> > virtualsquare/vde-2@8599321
> >
> > This hasn't landed yet but might as well pick that patch from
> > upstream (if it applies) instead of another downstream patch?
>
> @andir I'm not really familiar with this package, but I do see it
> being used in the actual python testing driver. Those sound like major
> changes, not really great for a stable release even if we're still in
> BETA.

I just thought the upstream patch my be as good as any abitrary
downstream distro patch. We can also use your proposed approach instead.
I really have no hard feelings either way.
