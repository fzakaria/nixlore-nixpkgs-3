From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make using separate debugging info easier.
Date: Thu, 19 May 2016 12:49:20 +0000
Message-ID: <15539.c220314247@nixpkgs.nixlore.dev>
In-Reply-To: <15539@nixpkgs.nixlore.dev>
References: <15539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15539#issuecomment-220314247
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it appears that the only thing that gets referenced is the package it came from

Upon closer inspection it also references all of the libraries the program is linked with. This probably still isn't a big deal as the package itself should reference these as well.
