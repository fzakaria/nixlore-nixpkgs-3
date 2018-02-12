From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GitKraken
Date: Mon, 12 Feb 2018 21:40:28 +0000
Message-ID: <14875.c365071409@nixpkgs.nixlore.dev>
In-Reply-To: <14875@nixpkgs.nixlore.dev>
References: <14875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14875#issuecomment-365071409
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a1russell @peti Someone did end up packaging GitKraken until [version 2.7.0](https://github.com/NixOS/nixpkgs/pull/27571/files)

I tried to update it now to version 3.3.4
It required the library libxcb for it to start, but once it starts it hangs on the splash screen animation.
And using gitkraken --log-file "/home/neo/Desktop/kraken.txt" doesn't output anything.
