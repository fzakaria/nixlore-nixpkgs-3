From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Sat, 23 Nov 2013 22:26:15 +0000
Message-ID: <1224.c29143329@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29143329
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try a really old ISO, to see if this is a bug that appeared in the last couple of years.

You could also boot into a working GNU/Linux installation, then run the NixOS installation scripts in a chroot environment.  It looks like the RackSpace instructions have some information about how to do this: https://nixos.org/wiki/Install_NixOS_on_Rackspace_Cloud_Servers .

Good luck!
