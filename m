From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] Remove KDE 4 desktop packages
Date: Tue, 21 Feb 2017 17:11:52 +0000
Message-ID: <22977.c281410265@nixpkgs.nixlore.dev>
In-Reply-To: <22977@nixpkgs.nixlore.dev>
References: <22977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22977#issuecomment-281410265
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the "removed outright" section there are various applications with a Frameworks 5 version, at least:
> 
>     choqok
>     kmymoney
>     partition-manager
>     kdesvn
>     rsibreak
> 
> PSI, semnotes are not by KDE.
> Basket is not by KDE anymore but it has a Frameworks-based beta .

I am aware that these are not part of KDE.

I was not able to find the Frameworks releases for these packages. I also didn't look hard, because they don't have maintainers in NixOS, anyway. If somebody wants to step forward and take the responsibility to be a maintainer, then I'll gladly put them back in.
