From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack2: update from b5bceb to 460063
Date: Thu, 27 Aug 2015 08:16:37 +0000
Message-ID: <9467.c135336367@nixpkgs.nixlore.dev>
In-Reply-To: <9467@nixpkgs.nixlore.dev>
References: <9467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9467#issuecomment-135336367
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@goibhniu I usually only use git snapshots if the build is fubar for one of
the releases or there is no release at all. I don't remember now what the
issue was but there was something wrong with the stable version at the time.

On Thu, Aug 27, 2015, 01:11 Andrew Kelley notifications@github.com wrote:

> ah, so if we added an expression for jack2-git, that would be OK for your
> development work (or if you override it locally)
> 
> It's not so bad working from my nixpkgs fork for now. But I'm also
> collaborating with people from other distros whose package managers have
> updated to include this fix. For example, debian:
> https://packages.debian.org/source/sid/jackd2
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9467#issuecomment-135335582.
