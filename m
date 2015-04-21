From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Tue, 21 Apr 2015 17:20:24 +0000
Message-ID: <6952.c94878361@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-94878361
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the un-escaped NIX_BUILD_TOP bug and the test condition which happened to be wrong as well. It is functional, but it's using the source stdenv method for setting things up to run ct-ng standalone. Unfortunately I don't have any more time to put into this (at the present moment) to investigate why it doesn't work with the pkg-config stuff setup.
