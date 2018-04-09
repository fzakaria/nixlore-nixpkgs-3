From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openzwave & pythonPackages.python_openzwave: init at 20180404 and 0.4.4
Date: Mon, 09 Apr 2018 08:11:52 +0000
Message-ID: <38577.c379670522@nixpkgs.nixlore.dev>
In-Reply-To: <38577@nixpkgs.nixlore.dev>
References: <38577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38577#issuecomment-379670522
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg git is used by openzwave build to find version-number from it's git-repo. So without it I got a warning that it doesn't exist. I don't think it matters very much for the actual usage though.

Getting warnings like this:
```
which: no git in (/nix/store/kp7q1wgj2n8s56vkpnamz708wvdr4qhy-doxygen-1.8.14/bin:/nix/store/gdlda7gxf1iwg6j0b4m40mg8w4gi2rmw-freetype-2.7.1-dev/bin:/nix/store/9wj6nikq0h48gmh8dhdr6dyqd54xgzk0-bzip2-1.0.6.0.1-bin/bin:/nix/store/k0k1pv36m1himk885kjl7hll8l9nqrmk-libpng-apng-1.6.34-dev/bin:/nix/store/abkbqmm7zspm22fbppxb2mpql27yzf2m-fontconfig-2.12.1-bin/bin:/nix/store/4s2z334lh2nyp25vgkf5rsjyppvzcf81-graphviz-2.40.1/bin:/nix/store/ikqbd879irr8dvrg5ln8dw8735n6d3i1-libxml2-2.9.7-dev/bin:/nix/store/r5l4lqv24cgj0phb27fybg0213bc5p11-libxml2-2.9.7-bin/bin:/nix/store/378vwwffwdp4pir08mfd6iz3nmj4zf7w-pkg-config-0.29.2/bin:/nix/store/dix5whv5hlhjjrvrr2l7w85qkrw7hxxp-which-2.21/bin:/nix/store/7inxdf88zz2msxmd3m6dhhxdsxkbad5k-patchelf-0.9/bin:/nix/store/n9kdl63krsqix92b9hz5hwfy2322zi3h-paxctl-0.9/bin:/nix/store/4r5kszyy0iirc5agfah45lvz7mnnsrb4-gcc-wrapper-7.3.0/bin:/nix/store/cm5znbhvylrh702hhsy9hnad7wk3v7xv-gcc-7.3.0/bin:/nix/store/jy6igfw7xawlhsyk7f7cjng8hd0dqdpf-glibc-2.26-131-bin/bin:/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin:/nix/store/1is4c0vfcs0q5i3ygij21y6z713lihw9-binutils-wrapper-2.28.1/bin:/nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin:/nix/store/jy6igfw7xawlhsyk7f7cjng8hd0dqdpf-glibc-2.26-131-bin/bin:/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin:/nix/store/8mii4rkzpmkcv3hyb4334sfm6jhjgscr-systemd-237/bin:/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin:/nix/store/3ixa5cn578zz4pr81a0rdkbi4dal748a-findutils-4.6.0/bin:/nix/store/p8x2s5ch40yybrkl57swp4b0rs2bnaki-diffutils-3.6/bin:/nix/store/r0wkp0vkw6wjfl0skmdpykabgj1bkyn2-gnused-4.4/bin:/nix/store/xd4m1v7q7kn902p8hvnfn79c2wjijlif-gnugrep-3.1/bin:/nix/store/hdpv6al52bz14mf8ffnjkp62f8haq3vd-gawk-4.2.1/bin:/nix/store/rng0r3whml1jql1s6ps11v7f8cxmna04-gnutar-1.30/bin:/nix/store/mrwabgy72d3ab6c80d21gmsw5lkixjnz-gzip-1.9/bin:/nix/store/9wj6nikq0h48gmh8dhdr6dyqd54xgzk0-bzip2-1.0.6.0.1-bin/bin:/nix/store/qz5lb9xwxy8rws569ra7v0i1asbk4g1l-gnumake-4.2.1/bin:/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin:/nix/store/h69mmb2cix9lyk4162wa72p0jcmw157x-patch-2.7.6/bin:/nix/store/qh62aip5awsbkgs4yzjwpdgzwpal72fd-xz-5.2.3-bin/bin)
```
