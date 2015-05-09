From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: don't use default /lib64/ when searching for libs
Date: Sat, 09 May 2015 13:22:35 +0000
Message-ID: <7698.c100484485@nixpkgs.nixlore.dev>
In-Reply-To: <7698@nixpkgs.nixlore.dev>
References: <7698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7698#issuecomment-100484485
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat not all packages use pkgconfig, that's the point.

On Sat, May 9, 2015 at 2:57 PM, Vladimír Čunát notifications@github.com
wrote:

> General note: I'm a bit anxious from everyone putting in lots of
> references like ${zlib}/lib/libz.so. At the very least it makes things
> fragile when splitting packages into multiple outputs. I would think we
> have pkg-config, libtool, and whatever else to do library and header
> searches for us. If they don't work (e.g. with cmake), we should fix those
> tools instead of "hard"-coding similar paths.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7698#issuecomment-100479645.

## 

NixOS Linux http://nixos.org
