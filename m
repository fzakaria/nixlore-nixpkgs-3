From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix ncurses compilation error
Date: Mon, 29 Aug 2016 04:00:13 +0000
Message-ID: <17842.c243027379@nixpkgs.nixlore.dev>
In-Reply-To: <17842@nixpkgs.nixlore.dev>
References: <17842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17842#issuecomment-243027379
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc

Yes, I no longer get the ncurses problem I was getting. However the build fails with cliquer ([logs](https://clbin.com/X73FT)).

In particular: `/nix/store/gd28ivv40gs4mjjmkf6zlzb71ydvx3y5-binutils-2.26.1/bin/ld: cl.o: relocation R_X86_64_32 against `.rodata' can not be used when making a shared object; recompile with -fPIC`.

The old Sage versions are available on some of the mirrors, but most of them do not have the old versions anymore so they can be reliably obtained from http://old.files.sagemath.org/src-old/. Upgrading to 7.3 would be the better solution.
