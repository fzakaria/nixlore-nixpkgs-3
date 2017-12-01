From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Use ruby 2.4
Date: Fri, 01 Dec 2017 04:24:35 +0000
Message-ID: <32191.c348397851@nixpkgs.nixlore.dev>
In-Reply-To: <32191@nixpkgs.nixlore.dev>
References: <32191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32191#issuecomment-348397851
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I didn't really look at the `vagrant` derivation before but it seems that we are not building `vagrant` from source for some reason but instead downloading the .deb.

I think it's a good idea to merge this one to solve the short-term issue and then address the issue of building from source.
There is an open PR for that. https://github.com/NixOS/nixpkgs/pull/30952
