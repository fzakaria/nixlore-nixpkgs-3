From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use single cython source for python2 and python3, just give 2 variables
Date: Sat, 22 Feb 2014 17:14:58 +0000
Message-ID: <1803.c35808085@nixpkgs.nixlore.dev>
In-Reply-To: <1803@nixpkgs.nixlore.dev>
References: <1803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1803#issuecomment-35808085
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`installPhase` doesn't affect anything, it might be that `buildPhase` is still needed.
