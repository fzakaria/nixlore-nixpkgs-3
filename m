From: "dm17" <dm17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Sun, 01 Nov 2020 14:16:12 +0000
Message-ID: <24346.c720095288@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-720095288
X-GitHub-Login: dm17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gentoo downloads dependencies into cache directory before building. Building is done in an offline network namespace.
> If build process tries to access network, build fails.
> Dependencies are tied to hashes so that they cannot be altered.
> So, you are going to get the same input every time.
> 
> By the way, I recommend artix linux for people who want a simple linux distribution where you don't have to build.
> I may try artix linux with s6 init system because s6 looks interesting.

@crocket 
I mentioned Darch because like NixOS it should allow for easily reproducible installations. I'm not as concerned with builds failing as reproducible installations and making "DevOps" easy. It should also work with Artix and all sorts of distros.
