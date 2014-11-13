From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmq: initial package
Date: Thu, 13 Nov 2014 10:49:58 +0000
Message-ID: <4969.c62873374@nixpkgs.nixlore.dev>
In-Reply-To: <4969@nixpkgs.nixlore.dev>
References: <4969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4969#issuecomment-62873374
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm yes you have a point. the libraries are called ... say libzmq, in other distros (i'll package that next!) and pyzmq etc etc. Since this is zmq itself and as you pointed out the tarball is called zeromq and this is the actual zeromq release, so i'll change it everything (in this package) to zeromq when i get a chance (will be in about 12 hours) and i'll probably also do libzmq and pyzmq while I'm at it. Does this make sense to anyone? I'll have a bit more of  think about it, and do a bit more reading on the zmq project website, and look at what debian and arch do.
