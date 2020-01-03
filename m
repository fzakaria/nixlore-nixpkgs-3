From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apr doesn't cross-compile
Date: Fri, 03 Jan 2020 10:47:23 +0000
Message-ID: <67259.c570537875@nixpkgs.nixlore.dev>
In-Reply-To: <67259@nixpkgs.nixlore.dev>
References: <67259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67259#issuecomment-570537875
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's how Gentoo solved this problem: https://github.com/gentoo/gentoo/blob/master/dev-libs/apr/apr-1.6.5-r1.ebuild (look for sections under tc-is-cross-compiler conditional)

Indeed need to add a couple more of those flags to make cross-compilation work.
