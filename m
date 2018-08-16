From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 15:32:22 +0000
Message-ID: <44288.c413587206@nixpkgs.nixlore.dev>
In-Reply-To: <44288@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#issuecomment-413587206
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18-08-16 08:27, Léo Gaspard wrote:
> > Why are you packaging 0.3.10-rc11 instead of 0.3.9?
> 
> That's a good question. The honest answer is, I didn't pay attention. However, giving it a bit more thorough look, it seems that 0.3.9 is 2 years old. Across Debian, rpmfind, Gentoo and Archlinux, the only equivalent package appears to be globalplatformpro-git from AUR, that is 0.3.10-rc8.[somegitrev].
> 
> I don't have strong opinions on rolling back to 0.3.9, though :) it looks like it's a package a bit like tinc: the pre-release is stable, and the officially-stable version is ancient -- but I don't have many data points to prove this.

In that case I think packaging the rc is okay, especially because its a release candidate and not a beta. But if you want to do that, please open an upstream issue asking for a new release and link to that in a comment by the `version` attribute.

> > [review comments]
> 
> I've replied to some of them, should have fixed everything in my last commit! Also just noticed I used 4-spaces indentation on this file, for my defense it wasn't my usual computer.

Alright I'll re-review. I would love if nix used some sensible indentation but of course the best indentation rule to follow is always the one of the project :)

> I've pushed two commits for ease of review, should all be squashed before merge :)

Thanks!

> Oh, and forgot to mention: thank you for your exhaustive review! :)

Thank you for understanding. I know that exhaustive review can be exhausting, but I think we should strive for a high quality standard :)
