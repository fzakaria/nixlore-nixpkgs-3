From: "lzhang10" <lzhang10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build python2.7-pycairo
Date: Fri, 09 Jun 2017 18:34:45 +0000
Message-ID: <26475.c307466657@nixpkgs.nixlore.dev>
In-Reply-To: <26475@nixpkgs.nixlore.dev>
References: <26475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26475#issuecomment-307466657
X-GitHub-Login: lzhang10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I just noticed another broken URL needs to be fixed in `pkgs/development/python-modules/pycairo/default.nix`:

from:
`http://www.linuxfromscratch.org/patches/blfs/svn/pycairo-1.10.0-waf_unpack-1.patch;`
to
`http://www.linuxfromscratch.org/patches/blfs/8.0/pycairo-1.10.0-waf_unpack-1.patch;`
