From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apt-offline: offline APT package manager
Date: Sat, 08 Mar 2014 03:13:16 +0000
Message-ID: <1837.c37087515@nixpkgs.nixlore.dev>
In-Reply-To: <1837@nixpkgs.nixlore.dev>
References: <1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1837#issuecomment-37087515
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @iElectric,

I don't actually have nixpkgs installed on any apt-based system, so I wasn't able to test the "set" or "install" features.  Do you havy any guess as to what's causing the error?  My own Debian system does indeed have a directory called /var/lib/apt/lists/partial .

My own use case was just using the "get" command so that my computer running NixOS could fetch packages for my non-networked Debian computer.  It actually didn't occur to me to try the other commands.  I think this package is useful even if only "get" works though.

James
