From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpdf: 3.04-> 4.00
Date: Fri, 25 Aug 2017 23:25:08 +0000
Message-ID: <28580.c325055072@nixpkgs.nixlore.dev>
In-Reply-To: <28580@nixpkgs.nixlore.dev>
References: <28580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28580#issuecomment-325055072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it missing a Makefile:

```
building path(s) ‘/nix/store/zxmnqc34yavbx9fg0p9dwyfcvlmcclvi-xpdf-4.00’
unpacking sources
unpacking source archive /nix/store/hpkwr44b5rhlcnhikhw9y0a7ll0cccxk-xpdf-4.00.tar.gz
source root is xpdf-4.00
setting SOURCE_DATE_EPOCH to timestamp 1502234570 of file xpdf-4.00/xpdf/pdftotext.cc
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install flags:
 install
make: *** No rule to make target 'install'.  Stop.
```
