From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Sun, 24 Nov 2013 22:27:57 +0000
Message-ID: <1224.c29168184@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29168184
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos has a kernel black list: boo.blacklistedKernelModules = [ ];
Maybe its most simple to install nixos on that disk using a second
computher, adding that option to configuration.nix disabling
nvidia/graphic related kernels (which ones), then plugging the disk into
your computer and retry.
Which modules to black list? Eventually try such (guessing).
http://askubuntu.com/questions/112302/how-do-i-disable-the-nouveau-kernel-driver

That could be a fast option to make progress. If you manage to get to
the root shell trying fixes will be faster.
