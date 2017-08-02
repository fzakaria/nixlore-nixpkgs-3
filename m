From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Wed, 02 Aug 2017 21:26:25 +0000
Message-ID: <27873.c319803618@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-319803618
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat unsurprisingly (to me, at least), it appears the breakage is somewhere in the giant wad of changes that was recently merged as 740d76371e; 2a48a62b9c, which immediately precedes it, works fine.

@FRidh, you did that merge, do you have any thoughts?
