From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pdftk on Darwin
Date: Thu, 28 Sep 2017 12:35:41 +0000
Message-ID: <29715.c332822519@nixpkgs.nixlore.dev>
In-Reply-To: <29715@nixpkgs.nixlore.dev>
References: <29715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29715#issuecomment-332822519
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also getting build errors but not sure if that's proper to report here:

```
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/liblto_plugin.so.0.0.0    
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/jvgenmain                 
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/collect2                  
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/cc1                       
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/cc1plus                   
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/lto1                      
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/lto-wrapper               
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/plugin/gengtype           
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/ecj1                      
shrinking /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/jc1                       
stripping (with flags -S) in /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/lib  /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/lib64  /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/libexec  /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/bin 
patching script interpreter paths in /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0                                           
/nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0/bin/rebuild-gcj-db: interpreter directive changed from "/bin/bash" to "/nix/store/flb9ar1xdd13c606aa4my9miy3iv4vyk-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-gcj-6.4.0.drv-0 in /nix/store/qxjpxjb5dkb5d0lhknd9rbla6lkxnr06-gcj-6.4.0...                
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
wrong ELF type                   
shrinking RPATHs of ELF executables and libraries in /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib                       
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libcc1.so.0.0.0                                              
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libcilkrts.so.5.0.0                                          
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libquadmath.so.0.0.0                                         
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libgcj_bc.so.1.0.0                                           
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libgij.so.17.0.0                                             
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libubsan.so.0.0.0                                            
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libgcj.so.17.0.0                                             
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libitm.so.1.0.0                                              
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libmpx.so.2.0.0                                              
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libgcc_s.so.1                                                
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libstdc++.so.6.0.22                                          
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libgomp.so.1.0.0                                             
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libasan.so.3.0.0                                             
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libgcj-tools.so.17.0.0                                       
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libgcj_bc.so                                                 
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libatomic.so.1.2.0                                           
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libssp.so.0.0.0                                              
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/liblsan.so.0.0.0                                             
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libmpxwrappers.so.2.0.0                                      
shrinking /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib/libtsan.so.0.0.0                                             
stripping (with flags -S) in /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib  /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib/lib64 
patching script interpreter paths in /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib                                       
checking for references to /tmp/nix-build-gcj-6.4.0.drv-0 in /nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib...            
shrinking RPATHs of ELF executables and libraries in /nix/store/1w9fwww0f89x6csc6p7c3ag3jxj2hbfd-gcj-6.4.0-man                       
gzipping man pages under /nix/store/1w9fwww0f89x6csc6p7c3ag3jxj2hbfd-gcj-6.4.0-man/share/man/                                        
patching script interpreter paths in /nix/store/1w9fwww0f89x6csc6p7c3ag3jxj2hbfd-gcj-6.4.0-man                                       
checking for references to /tmp/nix-build-gcj-6.4.0.drv-0 in /nix/store/1w9fwww0f89x6csc6p7c3ag3jxj2hbfd-gcj-6.4.0-man...            
shrinking RPATHs of ELF executables and libraries in /nix/store/aa50fs68h96576x5yfp1q4hnlna2z34z-gcj-6.4.0-info                      
patching script interpreter paths in /nix/store/aa50fs68h96576x5yfp1q4hnlna2z34z-gcj-6.4.0-info                                      
checking for references to /tmp/nix-build-gcj-6.4.0.drv-0 in /nix/store/aa50fs68h96576x5yfp1q4hnlna2z34z-gcj-6.4.0-info...           
cycle detected in the references of ‘/nix/store/cb5fkr0yf7pgd8jzq4gsw9xyqsvwa8ab-gcj-6.4.0-lib’                                      
cannot build derivation ‘/nix/store/yjf5p0bdvmh0rqp04radd5y07kpap37d-pdftk-2.02.drv’: 1 dependencies couldn't be built               
cannot build derivation ‘/nix/store/rcdfs6ljval0wjgfjnpfvir6m304iclg-system-path.drv’: 1 dependencies couldn't be built              
cannot build derivation ‘/nix/store/3zhxn1vvfgxaqdyy068468g1lx66pf95-nixos-system-subi-18.03pre116572.9824ca6975.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3zhxn1vvfgxaqdyy068468g1lx66pf95-nixos-system-subi-18.03pre116572.9824ca6975.drv’ failed                 
```

And pdftk is a very, very useful tool. I work a lot with PDFs and I did create some scripts for Dolpin integration:

https://github.com/sjau/pdfForts/blob/master/servicemenu.png

I even have a .nix file to install it:  https://github.com/sjau/pdfForts
