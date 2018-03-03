From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Sat, 03 Mar 2018 13:26:48 +0000
Message-ID: <35557.c370147463@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-370147463
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> howto get sqlalchemy 1.1.17 ?

I assume that the easiest way would be to override our `sqlalchemy` package for flexget.
Otherwise we'd have to use something like `pypi2nix`, but this has been discussed already: https://github.com/NixOS/nixpkgs/pull/34589#issuecomment-364046482
