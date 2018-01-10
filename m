From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: 0.25.3 -> 0.26
Date: Wed, 10 Jan 2018 12:44:13 +0000
Message-ID: <33680.c356591796@nixpkgs.nixlore.dev>
In-Reply-To: <33680@nixpkgs.nixlore.dev>
References: <33680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33680#issuecomment-356591796
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full build log:


```
these derivations will be built:
  /nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv
building '/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv'...
unpacking sources
unpacking source archive /nix/store/acn4c93dk40zmpwrkvd1jq00d39ii1cx-notmuch-0.26.tar.gz
source root is notmuch-0.26
setting SOURCE_DATE_EPOCH to timestamp 1515497301 of file notmuch-0.26/vim/syntax/notmuch-show.vim
patching sources
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/isxj6ca18mwc76kd9yypmpc5v0m88l5l-notmuch-0.26
Welcome to Notmuch, a system for indexing, searching and tagging your email.

We hope that the process of building and installing notmuch is quick
and smooth so that you can soon be reading and processing your email
more efficiently than ever.

If anything goes wrong in the configure process, you can override any
decisions it makes by manually editing the Makefile.config file that
it creates. Also please do as much as you can to figure out what could
be different on your machine compared to those of the notmuch
developers. Then, please email those details to the Notmuch list
(notmuch@notmuchmail.org) so that we can hopefully make future
versions of notmuch easier for you to use.

We'll now investigate your system to verify that all required
dependencies are available:

Sanity checking C compilation environment... Fail.
Executed: clang -g -O2 minimal.c -o minimal
ld: file not found: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
Sanity checking C++ compilation environment... Fail.
Executed: clang++ -g -O2 minimal.c -o minimal
clang-4.0: warning: treating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated]
ld: file not found: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
*** Error: Initial sanity checking of environment failed.  Please try
running configure in a clean environment, and if the problem persists,
report a bug.
builder for '/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv' failed with exit code 1
error: build of '/nix/store/wxwxrzwsbz239jvpk02x18cmc57ay40h-notmuch-0.26.drv' failed
```
