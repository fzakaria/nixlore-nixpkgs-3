From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.assimulo: init at 3.0 [WIP] [Help needed]
Date: Sat, 09 Feb 2019 00:18:56 +0000
Message-ID: <55408.c461990584@nixpkgs.nixlore.dev>
In-Reply-To: <55408@nixpkgs.nixlore.dev>
References: <55408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55408#issuecomment-461990584
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that you will want to build with openblas instead of liblapack and blas. The performance will be much better and this is the pattern that many other packages follow.
