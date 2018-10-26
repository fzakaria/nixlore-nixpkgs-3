From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Fri, 26 Oct 2018 12:13:28 +0000
Message-ID: <32175.c433387383@nixpkgs.nixlore.dev>
In-Reply-To: <32175@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#issuecomment-433387383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32175&attempt_id=7654a3e9-d350-4244-b52b-e2a3eef8fcaa)

Attempted: apt-dater

Partial log (click to expand)
```
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'aclocal' program is part of the GNU Automake package:
         <http://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <http://www.gnu.org/software/autoconf>
         <http://www.gnu.org/software/m4/>
         <http://www.perl.org/>
make: *** [Makefile:388: aclocal.m4] Error 127
builder for '/nix/store/az6yppbisk242h9mwvz94cfbkrv1pwy9-apt-dater-1.0.3.drv' failed with exit code 2
error: build of '/nix/store/az6yppbisk242h9mwvz94cfbkrv1pwy9-apt-dater-1.0.3.drv' failed
```
