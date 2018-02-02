From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RAxML: init at 8.2.11 (SSE3 & MPI)
Date: Fri, 02 Feb 2018 16:20:34 +0000
Message-ID: <34531.c362632056@nixpkgs.nixlore.dev>
In-Reply-To: <34531@nixpkgs.nixlore.dev>
References: <34531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34531#issuecomment-362632056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34531&attempt_id=none)

Partial log (click to expand)
```
gcc  -o raxmlHPC-PTHREADS-SSE3 axml.o  optimizeModel.o multiple.o searchAlgo.o topologies.o parsePartitions.o treeIO.o models.o bipartitionList.o rapidBootstrap.o evaluatePartialGenericSpecial.o evaluateGenericSpecial.o newviewGenericSpecial.o makenewzGenericSpecial.o   classify.o  fastDNAparsimony.o fastSearch.o leaveDropping.o rmqs.o rogueEPA.o ancestralStates.o  mem_alloc.o eigen.o   -lm -pthread   
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p91p9dd2hg0ipfgv4s9br5mq0mns0ay6-RAxML-8.2.11
shrinking /nix/store/p91p9dd2hg0ipfgv4s9br5mq0mns0ay6-RAxML-8.2.11/bin/raxmlHPC-PTHREADS-SSE3
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p91p9dd2hg0ipfgv4s9br5mq0mns0ay6-RAxML-8.2.11/bin 
patching script interpreter paths in /nix/store/p91p9dd2hg0ipfgv4s9br5mq0mns0ay6-RAxML-8.2.11
checking for references to /tmp/nix-build-RAxML-8.2.11.drv-0 in /nix/store/p91p9dd2hg0ipfgv4s9br5mq0mns0ay6-RAxML-8.2.11...
/nix/store/p91p9dd2hg0ipfgv4s9br5mq0mns0ay6-RAxML-8.2.11
```
