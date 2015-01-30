From: "ashalkhakov" <ashalkhakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Fri, 30 Jan 2015 11:07:47 +0000
Message-ID: <5197.c72185931@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-72185931
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it does something more complicated. Having Gorm in PATH is not
sufficient. I'll take a look at this issue after tackling NSNotifications
not working.

2015-01-30 16:57 GMT+06:00 lethalman notifications@github.com:

> Does it run just a gorm executable, or needs some lib etc.? If it's just
> an executable, then forget about gorm in project center. The user will
> eventually install gorm and will be IN PATH for projectcenter.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-72184924.

## 

Cheers,
Artyom Shalkhakov
