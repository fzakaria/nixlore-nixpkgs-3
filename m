From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pdftk on Darwin
Date: Fri, 29 Sep 2017 21:09:58 +0000
Message-ID: <29715.c333239959@nixpkgs.nixlore.dev>
In-Reply-To: <29715@nixpkgs.nixlore.dev>
References: <29715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29715#issuecomment-333239959
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux the tools are there, even though not directly visible (i.e. only in the unwrapped compiler)
```
$ ls /nix/store/xp461jc29wmfixkbvv8gnxbfhb8hvsk1-gcj-6.4.0/bin/
aot-compile    gcc         gcjh       gjarsigner     grmic         jv-convert                          x86_64-unknown-linux-gnu-gcc-ar
c++            gcc-ar      gcov       gjavah         grmid         rebuild-gcj-db                      x86_64-unknown-linux-gnu-gcc-nm
cpp            gcc-nm      gcov-dump  gjdoc          grmiregistry  x86_64-unknown-linux-gnu-c++        x86_64-unknown-linux-gnu-gcc-ranlib
g++            gcc-ranlib  gcov-tool  gkeytool       gserialver    x86_64-unknown-linux-gnu-g++        x86_64-unknown-linux-gnu-gcj
gappletviewer  gcj         gij        gnative2ascii  gtnameserv    x86_64-unknown-linux-gnu-gcc
gc-analyze     gcj-dbtool  gjar       gorbd          jcf-dump      x86_64-unknown-linux-gnu-gcc-6.4.0
```
