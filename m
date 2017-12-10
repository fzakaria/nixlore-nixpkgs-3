From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcHEAD: 8.3.20170808 -> 8.5.20171209
Date: Sun, 10 Dec 2017 09:29:35 +0000
Message-ID: <32503.c350535675@nixpkgs.nixlore.dev>
In-Reply-To: <32503@nixpkgs.nixlore.dev>
References: <32503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32503#issuecomment-350535675
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously that part of the configure output looked like this:
```
checking for perl... /nix/store/p5l6zlpss8lf5927p8pcc597rs6ijmfn-perl-5.24.3/bin/perl
checking version of gcc... 4.0.1
checking whether GCC supports -no-pie... no
checking whether C compiler is clang... yes
```
Clearly the version of "gcc" is the version of clang. The new failure might be an upstream bug. Could someone investigate or report it?
