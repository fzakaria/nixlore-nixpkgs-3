From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use single cython source for python2 and python3, just give 2 variables
Date: Fri, 21 Feb 2014 17:43:09 +0000
Message-ID: <1803.c35754152@nixpkgs.nixlore.dev>
In-Reply-To: <1803@nixpkgs.nixlore.dev>
References: <1803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1803#issuecomment-35754152
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With python refactoring I just pushed you should just remove `buildPhase` and `installPhase` and you'd get python3 support out of the box.
