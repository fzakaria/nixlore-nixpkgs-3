From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: improvements
Date: Thu, 29 Oct 2015 11:59:11 +0000
Message-ID: <10219.c152157402@nixpkgs.nixlore.dev>
In-Reply-To: <10219@nixpkgs.nixlore.dev>
References: <10219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10219#issuecomment-152157402
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cpages, yes I drew my inspiration from @ttuegel work (immutable syscoca db). However, 
to generalize to all kde4 packages in the same way as he did would take far more build time,
test time and nix fu that I actually can offer (which would be really great to do by the way) 
so I tried to limit damage to this single package so as to avoid breaking any other.

One thing that this brings tough is that it proves the immutable sycoca database technique 
is applicable to kde4 pakages (this is most likely one of the most complex kde4 package) as
well if anyone is ready to take the time required and as a  bonus (which is what I needed in
the first place), a fully functional digikam application.
