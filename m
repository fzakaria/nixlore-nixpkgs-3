From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Thu, 29 Oct 2015 12:20:25 +0000
Message-ID: <10219.c152162049@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-152162049
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that this brings tough is that it proves the immutable sycoca database technique
> is applicable to kde4 pakages (this is most likely one of the most complex kde4 package) as
> well if anyone is ready to take the time required and as a bonus (which is what I needed in
> the first place), a fully functional digikam application.

I actually had to abandon the immutable-sycoca part of my project (for now). It seems most applications want to update the sycoca database at startup; maybe because the timestamp is so far in the past? This may not be a problem for KDE 4, YMMV.
