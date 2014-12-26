From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update aliceml to use git version of Alice ML
Date: Fri, 26 Dec 2014 10:40:04 +0000
Message-ID: <5013.c68135327@nixpkgs.nixlore.dev>
In-Reply-To: <5013@nixpkgs.nixlore.dev>
References: <5013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5013#issuecomment-68135327
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current aliceml build (not this PR) I'm getting this issue:
x86_64 arch

```
$ nix-env -i aliceml
....
gecode-1.3.1/examples/stress-domain.cc
gecode-1.3.1/examples/timer.hh
gecode-1.3.1/Makefile.contribs
gecode-1.3.1/doxygen.hh.in
gecode-1.3.1/configure
gecode-1.3.1/Makefile.in
gecode-1.3.1/LICENSE
gecode-1.3.1/Makefile.dep
gecode-1.3.1/changelog.in
gecode-1.3.1/doxygen.conf.in
gecode-1.3.1/configure.ac
gecode-1.3.1/gecode.m4
gecode-1.3.1/configure.ac.in
gecode-1.3.1/install-sh
checking for g++... g++
checking for C++ compiler default output file name... configure: error: C++ compiler cannot create executables
See `config.log' for more details.
builder for ‘/nix/store/svv07154sna10qrzkzz9601kwb7gy2qq-aliceml-1.4.drv’ failed with exit code 77
error: build of ‘/nix/store/svv07154sna10qrzkzz9601kwb7gy2qq-aliceml-1.4.drv’ failed

```
