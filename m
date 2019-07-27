From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3llo: init at 0.3.0
Date: Sat, 27 Jul 2019 12:20:10 +0000
Message-ID: <65370.c515679972@nixpkgs.nixlore.dev>
In-Reply-To: <65370@nixpkgs.nixlore.dev>
References: <65370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65370#issuecomment-515679972
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why is there an underscore in the attribute name when the repo doesn't name the tool that way?
>
> Nix doesn't like attribute names with a number at first. I was unsure how to deal with this and I just used this pattern from other tools like _1password.

I think we can just make it `"3llo"` in `all-packages.nix`.

> > It would be nice if this program self documented itself instead of erroring ungracefully when you don't set the aforementioned environment variables
>
> In fact you're right. Not sure if I can make it today, but I'll prepare an upstream patch for this (unless there's something that just didn't land in the release :) )

That would be really excellent if you did :sparkles: 

> > Would this be a better fit for tools since it's such a small program?
> Hmm, probably yes.... I'd like to note though that I actually dislike this section-based approach as it makes it IMHO way harder to find an appropriate place for a new package and I honestly doubt that many people benefit from this... at least whenever I look for something I either grep over nixpkgs or all-packages.nix.

I think it helps with breaking up the psuedo alphabetization. Then at least you can see it restarting
at least in definite sections.
