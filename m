From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oraclejdk8, buildpath for archive not recognized
Date: Tue, 12 May 2015 06:16:59 +0000
Message-ID: <7382.c101148400@nixpkgs.nixlore.dev>
In-Reply-To: <7382@nixpkgs.nixlore.dev>
References: <7382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7382#issuecomment-101148400
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here. 

I'd suggest installing proprietary software into user-local environments though.

It's basically garbage and garbage should be contained.

Anyway, most certainly I'll look into this issue next weekend.

UPD:
Builds OK on nixpkgs master: 
Tue May 12 08:17:51:918738826 sweater@chill / 
λ nix-env -f /nixpkgs -i oraclejdk
installing ‘oraclejdk-8u45’
_snip_
