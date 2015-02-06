From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build mozilla: (error: 'RemoveEntry' was not declared in this scope)
Date: Fri, 06 Feb 2015 20:59:51 +0000
Message-ID: <6199.c73311324@nixpkgs.nixlore.dev>
In-Reply-To: <6199@nixpkgs.nixlore.dev>
References: <6199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6199#issuecomment-73311324
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`
make[1]: Leaving directory `/tmp/nix-build-mozilla-1.7.12.drv-0/mozilla'
`

I think we should remove this nix expression.  This thing has been on the ftp since 2005.
If you want xulrunner, just use firefox.  Xulrunner is no longer distributed as a standalone program as far as I know.

`
firefox -app <path>
`
