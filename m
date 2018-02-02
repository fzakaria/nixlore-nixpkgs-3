From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RAxML: init at 8.2.11 (SSE3 & MPI)
Date: Fri, 02 Feb 2018 16:27:10 +0000
Message-ID: <34531.c362633874@nixpkgs.nixlore.dev>
In-Reply-To: <34531@nixpkgs.nixlore.dev>
References: <34531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34531#issuecomment-362633874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34531&attempt_id=3192dcc9-3558-4048-8bf4-93b5e86af926)

Partial log (click to expand)
```
mpicc  -o raxmlHPC-MPI axml.o  optimizeModel.o multiple.o searchAlgo.o topologies.o parsePartitions.o treeIO.o models.o bipartitionList.o rapidBootstrap.o evaluatePartialGenericSpecial.o evaluateGenericSpecial.o newviewGenericSpecial.o makenewzGenericSpecial.o   classify.o fastDNAparsimony.o fastSearch.o leaveDropping.o rmqs.o rogueEPA.o ancestralStates.o  mem_alloc.o eigen.o  -lm  
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s8sz4zg2vkj65j94gpv2py7yim4nslr3-RAxML-8.2.11
shrinking /nix/store/s8sz4zg2vkj65j94gpv2py7yim4nslr3-RAxML-8.2.11/bin/raxmlHPC-MPI
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s8sz4zg2vkj65j94gpv2py7yim4nslr3-RAxML-8.2.11/bin 
patching script interpreter paths in /nix/store/s8sz4zg2vkj65j94gpv2py7yim4nslr3-RAxML-8.2.11
checking for references to /tmp/nix-build-RAxML-8.2.11.drv-0 in /nix/store/s8sz4zg2vkj65j94gpv2py7yim4nslr3-RAxML-8.2.11...
/nix/store/s8sz4zg2vkj65j94gpv2py7yim4nslr3-RAxML-8.2.11
```
