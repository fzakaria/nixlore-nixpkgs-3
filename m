From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: we package waf, no reason to inline it
Date: Mon, 10 Apr 2017 11:26:18 +0000
Message-ID: <24790.c292922510@nixpkgs.nixlore.dev>
In-Reply-To: <24790@nixpkgs.nixlore.dev>
References: <24790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24790#issuecomment-292922510
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So all other packages except for ```pflask``` embed ```waf```.

So just because we can use the version in nixpkgs to build mpv doesn't mean it will continue to be the case of course. I'm still in favour of just using the version we have as it makes mpv simpler (not by much admittedly). 

Any thoughts from the maintainer, @aszlig ?
