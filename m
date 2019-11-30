From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ws4py: disabling for python2
Date: Sat, 30 Nov 2019 02:18:15 +0000
Message-ID: <74444.c559905165@nixpkgs.nixlore.dev>
In-Reply-To: <74444@nixpkgs.nixlore.dev>
References: <74444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74444#issuecomment-559905165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, but I don't see why we have to be pro-active about removing them if they still build and function as expected.

There's certain packages like sage, which still heavily depend on python2 to function. 

Unless there's a pressing reason to disable python2 packages, I'm fine with keeping around frozen versions
