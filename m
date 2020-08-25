From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Tue, 25 Aug 2020 10:37:29 +0000
Message-ID: <32405.c679946141@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-679946141
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on the `defaultPackages` idea. We really need to decouple
> what we test to yield a working system

from

> what people might want in a standard installation

Could also be done without an additional option of course, but I think its nice to have a place where this distinction is reified in the source.
