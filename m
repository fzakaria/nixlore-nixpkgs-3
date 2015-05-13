From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: build wineStaging with 64bit support
Date: Wed, 13 May 2015 16:19:24 +0000
Message-ID: <7798.c101733405@nixpkgs.nixlore.dev>
In-Reply-To: <7798@nixpkgs.nixlore.dev>
References: <7798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7798#issuecomment-101733405
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stpnbs thanks a lot for the pointer!
I just attempted to recreate the error, in order to try your fix. So I checked out the current unstable channel and cherry-picked the relevant wine commits (to save on all the rebuilds in current master). Curiously enough, it built just like that.

I will retry the build based on master, later on my home machine and see if I can reproduce the build error that way. In the meantime, I'd be very glad for anyone to reproduce my build failure and/or success:

This is the state, that just built for me: https://github.com/bendlas/nixpkgs/tree/unstable-wine64

This is the earlier failing build, rebased on current master, if the build failure was deterministic, hence introduced by a commit after unstable, it should still fail: https://github.com/bendlas/nixpkgs/tree/wine64
