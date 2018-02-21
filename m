From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Wed, 21 Feb 2018 20:13:46 +0000
Message-ID: <11018.c367456539@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-367456539
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank You for not forgetting this bug report. 
Honestly, thank You, but I have came to a conclusion that absolutely
ALL current package COLLECTIONS, not necessarily packaging systems,
are flawed, because in reality a binary should have a unique version
that changes whenever at least one of the following things changes:

- compiler version
- compiler "make"(GCC vs LLVM vs the abandoned Borland C++ vs whatever other compiler)
- operating system (Linux vs BSD vs MINIX vs ...)
- CPU (ARM_version_something vs i386 vs i486 vs Pentium_1 vs Pentium_2 vs ... RISCV_someversion)
- hardware (x86 vs Raspberry Pi 1, vs Raspberry Pi 2 vs R.Pi3 vs ...)
- any of the compiler flags
- version of any of the dependencies
- the set of dependencies

Alternative is some truly rigorous set of tests, but that is not the reality right now and 
I do not see, how any packaging system can even enforce it, because it's the job
of a package maintainer to create the tests and I do not see, how it would be
socially possible. 

Also, from privacy and censorship point of view the assumption that 
there is always some package distribution server available online
DOES NOT HOLD. The current packaging systems, as far as I know,
all use some central servers, which can be CENSORED CENTRALLY.

So, thank You, but I'm actually trying to build my own set of packages
that use my own "standards". I do not see, how anybody can help me with that.

Thank You for reading my comment and 
thank You for trying to help me  :-)
