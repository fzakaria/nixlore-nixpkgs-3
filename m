From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to gcc 4.7
Date: Mon, 21 Jan 2013 10:57:35 +0000
Message-ID: <237.c12492962@nixpkgs.nixlore.dev>
In-Reply-To: <237@nixpkgs.nixlore.dev>
References: <237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237#issuecomment-12492962
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that gcc-4.7 is quite well supported now and we should get almost everything to build, perhaps with a little work. Packages that won't work could be build temporarily with an older version, we've got nix don't we :-)

Fedora uses it since 17 and in Gentoo the list of problems is quite short https://bugs.gentoo.org/show_bug.cgi?id=gcc-4.7 ... so there will be sources in which we can find solutions to the problems.

Example motivation (from http://gcc.gnu.org/gcc-4.7/changes.html): LTO improvements

> The serial stage of linking Firefox has been sped up by about a factor of 10.

@rbvermaa: merging the two testing branches would solve the double-building overhead
