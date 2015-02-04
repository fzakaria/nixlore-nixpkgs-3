From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: added a derivation to install the terminfo only.
Date: Wed, 04 Feb 2015 17:36:36 +0000
Message-ID: <6141.c72900266@nixpkgs.nixlore.dev>
In-Reply-To: <6141@nixpkgs.nixlore.dev>
References: <6141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6141#issuecomment-72900266
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry but that doesn't make sense to me, and from what I've tested, it doesn't work as you describe.
The build/install steps are executed through a makefile, ie in bash, not in nix language, how would that benefit from laziness ?

On my system, `nix-env -iA nixos.pkgs.rxvt_unicode.terminfo` fetched, built and installed both rxvt-unicode and its terminfo.
