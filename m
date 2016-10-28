From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gringo fails to build in master
Date: Fri, 28 Oct 2016 18:46:42 +0000
Message-ID: <19950.c256998348@nixpkgs.nixlore.dev>
In-Reply-To: <19950@nixpkgs.nixlore.dev>
References: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-256998348
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not tested the patch.

Le Ven 28 Oct 2016 19:38, Frederik Rietdijk notifications@github.com a
écrit :

> After undoing the commit the build of gringo is successful again, so it
> definitely seems scons related. None of the other packages that use scons
> fails building though.
> 
> The documented method to install was how it was before, although nowadays
> all Python packages are build as a wheel and then installed. Somehow
> something is different there. I did remove two options in that commit, one
> which was a compiler optimization. When I do pass those, the error still
> occurs.
> 
> If the patch makes it build again, I suggest using it and reporting it
> upstream.
> 
> —
> You are receiving this because you authored the thread.
> 
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-256982013,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/ABDpZdtgNtgKPREGu2_fbSPkeiUV5POzks5q4jMEgaJpZM4KjmJA
> .
