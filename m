From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Mon, 25 Jun 2018 02:29:16 +0000
Message-ID: <42407.c399813365@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-399813365
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 32bit IIRC it's a mild SNAFU re:ssp -- solved slightly differently on different musl-based distributions, I forget the details. I've tried various approaches to addressing this in branches on my fork, but think was still testing what the best solution was. And since we dropped 32bit support in theory, I didn't finish looking into this.

You're only seeing it on i686 right?

----

GHC should work now -- ghc822 anyway, as of PR merged yesterday. :D
