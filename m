From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Tue, 12 Nov 2019 18:17:38 +0000
Message-ID: <73158.c553028907@nixpkgs.nixlore.dev>
In-Reply-To: <73158@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#issuecomment-553028907
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks almost good :)
> Please address the comments and change the indentation back to two spaces instead of 4. See the [manual](https://nixos.org/nixpkgs/manual/#chap-conventions).

Thanks, this has been done.



> do you mind squashing the commits? I would do two, one where you freeze the python2 version, and another where you bump the python3 version, otherwise looks okay...
> 
> I would prefer to have some unit tests, generally these don't require network access.

Squashed into two as asked (nice git exercise)

It seems that it would be hard to override pytest to run only the tests that do not require networking.
