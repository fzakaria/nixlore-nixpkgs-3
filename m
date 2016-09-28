From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plan9port build broken on non-nixos
Date: Wed, 28 Sep 2016 20:37:45 +0000
Message-ID: <19055.c250292091@nixpkgs.nixlore.dev>
In-Reply-To: <19055@nixpkgs.nixlore.dev>
References: <19055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19055#issuecomment-250292091
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work-around: such things shouldn't happen if you enable [sandboxing](http://nixos.org/nix/manual/#conf-build-sandbox-paths). Unfortunately, setting it up is a little cumbersome on non-NixOS, as you have to manually specify the paths to bash and glibc.
