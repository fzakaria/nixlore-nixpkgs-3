From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy390 fails to build with linux_latest
Date: Sun, 21 Jul 2019 15:05:31 +0000
Message-ID: <65219.c513562175@nixpkgs.nixlore.dev>
In-Reply-To: <65219@nixpkgs.nixlore.dev>
References: <65219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65219#issuecomment-513562175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use an older kernel.  Even nixos-unstable still defaults to 4.19 branch.

Another option is trying to find a fix for that combination &ndash; often one can find these in Nvidia forums or bleeding-edge distros (Arch, Gentoo).  The compatibility for 5.2 line will probably appear upstream after some time, but by then `linux_latest` might be 5.3 already...
