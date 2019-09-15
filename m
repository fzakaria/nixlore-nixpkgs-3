From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Sun, 15 Sep 2019 09:39:10 +0000
Message-ID: <68546.c531550609@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-531550609
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect that the Tor project does not distribute old versions of their software due to its security-critical nature. Also, because it is networking software, there are probably compatibility concerns.
> 

[Here's an archive](https://archive.torproject.org/tor-package-archive/torbrowser/?C=M;O=D) of every release since forever. Maybe we could/should use?


> As for the GitHub repo, it's a mess and has not updated properly in a year, so it doesn't have releases later than 8.0.2.

Well, their CI puts a version [here](https://github.com/TheTorProject/gettorbrowser/tree/torbrowser-releases) (currently ~15 day old 8.5.4) probably not helpful... that archive might help, though.
