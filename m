From: "iand675" <iand675@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: init at 1.1.10
Date: Sun, 23 Aug 2015 22:16:31 +0000
Message-ID: <9401.c133945862@nixpkgs.nixlore.dev>
In-Reply-To: <9401@nixpkgs.nixlore.dev>
References: <9401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9401#issuecomment-133945862
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the error that I get without automake114x:
```
building
make flags: SHELL=/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash
CDPATH="${ZSH_VERSION+.}:" && cd . && /nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash /tmp/nix-build-libbson-1.1.10.drv-0/libbson-1.1.10.tar.gz/build/autotools/missing aclocal-1.14 -I build/autotools/m4
/tmp/nix-build-libbson-1.1.10.drv-0/libbson-1.1.10.tar.gz/build/autotools/missing: line 81: aclocal-1.14: command not found
WARNING: 'aclocal-1.14' is missing on your system.
         You should only need it if you modified 'acinclude.m4' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'aclocal' program is part of the GNU Automake package:
         <http://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <http://www.gnu.org/software/autoconf>
         <http://www.gnu.org/software/m4/>
         <http://www.perl.org/>
Makefile:849: recipe for target 'aclocal.m4' failed
make: *** [aclocal.m4] Error 127
builder for ‘/nix/store/pq2g5wf5xrlskbxpvw1i8ab1lzw6wa10-libbson-1.1.10.drv’ failed with exit code 2
```
