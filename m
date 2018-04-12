From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Thu, 12 Apr 2018 04:33:02 +0000
Message-ID: <38636.c380674974@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380674974
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the previous two PRs could have been transformed into tests preventing
the broken behavior.

On Thu, Apr 12, 2018, 1:39 AM Will Dietz, <notifications@github.com> wrote:

> @dtzWill <https://github.com/dtzWill> Now, how would you have avoided it
> ? I was indeed quite ashamed by this abysmal performance but could not find
> a perfect way to avoid it in the future.
>
> I'm not sure, sorry for any implications it was a failure on your part
> (specifically or otherwise).
> I was just frustrated, hopefully understandably so, that my mistake
> (missing the perl problems) failed to prevent others from wasting time on
> it, repeatedly. It seems like something that could be avoided, although as
> you point out it's difficult to identify any particular point of failure.
>
> That said, this round got the issue more attention and some excellent
> investigation, so maybe it was for the best? 😁
> ------------------------------
>
> Sounds like a bot would be best for detecting duplicate PR's, I certainly
> don't think you did anything wrong given your search query. Would this be a
> reasonable feature for @GrahamcOfBorg <https://github.com/GrahamcOfBorg>
> to grow?
> ------------------------------
>
> I agree tests would help here (catch the broken behavior). I believe I've
> seen that talk, but will look again to make sure and revisit its points :).
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380628811>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlgkIxt5njm897oHBIkPVkOuNWWflks5tnpRGgaJpZM4TMHIk>
> .
>
