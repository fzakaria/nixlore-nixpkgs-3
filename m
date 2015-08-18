From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation indexes
Date: Tue, 18 Aug 2015 22:56:50 +0000
Message-ID: <9326.c132384443@nixpkgs.nixlore.dev>
In-Reply-To: <9326@nixpkgs.nixlore.dev>
References: <9326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9326#issuecomment-132384443
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds less than 50 symlinks there on my system with pretty much every
usable core and half of graphical packages installed (because most
packages have everything under `/share/doc/<package-name>` in their
respective outputs and `buildEnv` symlinks to those), but simplifies
documentation browsing a whole lot. I insist that it should be there.
