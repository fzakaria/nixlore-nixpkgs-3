From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang wrapper depends unnecessarily on gcc
Date: Fri, 10 Oct 2014 14:18:47 +0000
Message-ID: <4411.c58661764@nixpkgs.nixlore.dev>
In-Reply-To: <4411@nixpkgs.nixlore.dev>
References: <4411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4411#issuecomment-58661764
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually some of the `crt` files come from glibc, but these ones come with gcc:

crtprec32.o
crtendS.o
crtbeginS.o
crtfastmath.o
crtprec64.o
crtbeginT.o
crtprec80.o
crtbegin.o
crtend.o
