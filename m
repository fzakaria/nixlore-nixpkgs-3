From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-iris depends on pylast-3.0.0 now, which does not support python2.7 anymore
Date: Sat, 09 Mar 2019 22:43:14 +0000
Message-ID: <56940.c471228993@nixpkgs.nixlore.dev>
In-Reply-To: <56940@nixpkgs.nixlore.dev>
References: <56940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56940#issuecomment-471228993
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following commit brings this breakage:
fd09856c864d27025856144b30e5c117011f1539

This is quite a funny issue actually! There is an old PR which hasn't been merged because of this issue:
#53553

@FRidh is it possible to revert this commit or do we need to split the package for Python 2.7 so that the python3 Version stays at pylast Version 3?
