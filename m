From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Mon, 20 Jan 2020 20:13:25 +0000
Message-ID: <77985.c576416336@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576416336
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really for or against this, but I wanted to mention that Gentoo seems to carry a bunch of patches, including stuff like this [patch](https://gitweb.gentoo.org/proj/gcc-patches.git/tree/4.9.4/gentoo/100_all_avoid-ustat-glibc-2.28.patch), to fix compilation of older compilers with newer glibcs.
