From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxGTK31: 3.1.2 -> 3.1.3
Date: Tue, 16 Jun 2020 16:39:37 +0000
Message-ID: <87810.c644879834@nixpkgs.nixlore.dev>
In-Reply-To: <87810@nixpkgs.nixlore.dev>
References: <87810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87810#issuecomment-644879834
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   @peterhoeg is there a PR/issue tracking your progress (and intent) for the
>   wxGTK*-gtk3 transition?
>   it kinda seemed to come out of nowhere...

Not really, no.

It just started because I had to fix it for filezilla some time ago and there are some open PRs to address both the regular transition from gtk2 to gtk3 as well as changing the default for wxgtk.

The way to go about this is to swap wxgtk30/31 to alias -gtk3 and then just specifically use wxgtk30-gtk2 for those that need it.

I know @worldofpeace really wants to do the gtk2 -> gtk3 move, so maybe there are some additional hands there!
