From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.5.17 -> 1.6.20
Date: Mon, 22 Oct 2018 11:25:18 +0000
Message-ID: <48553.r166891122@nixpkgs.nixlore.dev>
In-Reply-To: <48553@nixpkgs.nixlore.dev>
References: <48553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48553#pullrequestreview-166891122
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

FWIW `nox-review` did complete successfully on x64-linux :

```shell
Result in /[...]/nox-review-_rxyyslp
total 0
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result -> /nix/store/h57vc3cb2pjf79bzn7hcz4kapa8ff5ah-nix-prefetch-cvs
lrwxrwxrwx 1 zzzz users 62 22 oct.  13:13 result-10 -> /nix/store/rijzmdv3a3i7jl1isx8zar1bzzn653wa-aws-sdk-cpp-1.6.20
lrwxrwxrwx 1 zzzz users 65 22 oct.  13:13 result-11 -> /nix/store/hd3blhv4k1sbgnhg7sg8j71iwwmy1bz9-gnome-software-3.28.2
lrwxrwxrwx 1 zzzz users 57 22 oct.  13:13 result-12 -> /nix/store/ikaz28yzp0329spnas1527c5df3iqnz6-nix-pin-0.4.0
lrwxrwxrwx 1 zzzz users 57 22 oct.  13:13 result-13 -> /nix/store/kqrbrvgy153d3vcbymlqimdsycr16c68-osquery-3.2.9
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-14-bin -> /nix/store/z1i0lmhbjax46bi56jdad4s80wxk5xhs-go2nix-1.3.0-bin
lrwxrwxrwx 1 zzzz users 67 22 oct.  13:13 result-15 -> /nix/store/m2p3k2zm0bdbp44q659n5aaiappg9zkz-nix-2.1pre6377_954d1f4d
lrwxrwxrwx 1 zzzz users 61 22 oct.  13:13 result-16 -> /nix/store/h3nchwjq7k6rbisry381p7lz5f2ms978-nix-plugins-5.0.0
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-17 -> /nix/store/jkxjfwmdrg24pm76f2aclsfa321gm2h6-nix-prefetch-svn
lrwxrwxrwx 1 zzzz users 67 22 oct.  13:13 result-18 -> /nix/store/wacgdbbh8vkjv62y8dfljr0zvjxk61rv-nix-update-source-0.6.3
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-19 -> /nix/store/2h98m9gcylv9nbykncq26qklnhcnbj7w-nix-prefetch-bzr
lrwxrwxrwx 1 zzzz users 78 22 oct.  13:13 result-2 -> /nix/store/fc8xwwy93wzbrjsxjx44wx08l54flz76-quicklisp-to-nix-system-info-1.0.0
lrwxrwxrwx 1 zzzz users 66 22 oct.  13:13 result-20 -> /nix/store/4qydzvkngrnqyvl0z69aqn7d60vz9gl0-common-updater-scripts
lrwxrwxrwx 1 zzzz users 67 22 oct.  13:13 result-21 -> /nix/store/2v9w5bc15z5ilp02syzcks5c2ir7jmq4-gnome-packagekit-3.28.0
lrwxrwxrwx 1 zzzz users 61 22 oct.  13:13 result-22 -> /nix/store/q2f4bpq8gskck6jlq5j7nwzv8dnyrdn7-packagekit-1.1.11
lrwxrwxrwx 1 zzzz users 67 22 oct.  13:13 result-23 -> /nix/store/5mh1wa599rgxvkjwnhhy3hjavxnmgp7j-python3.6-nixpkgs-0.2.2
lrwxrwxrwx 1 zzzz users 56 22 oct.  13:13 result-24 -> /nix/store/fhf50p184h4p8327r246j1mi6iydsvwx-vulnix-1.7.1
lrwxrwxrwx 1 zzzz users 55 22 oct.  13:13 result-25 -> /nix/store/6f5dvaiv9vhxmb72k4fzk3964inhnfhh-nixui-0.2.1
lrwxrwxrwx 1 zzzz users 64 22 oct.  13:13 result-26 -> /nix/store/rz8f1ysg6wd6i8q5fvbjgfrng7ng696y-nix-prefetch-scripts
lrwxrwxrwx 1 zzzz users 58 22 oct.  13:13 result-27 -> /nix/store/r5mwdci8435rbrranjsib76vjyl4kf3b-disnixos-0.7.1
lrwxrwxrwx 1 zzzz users 68 22 oct.  13:13 result-28 -> /nix/store/0lwkdidms9kqccjq6pdnjdfhxkgqhwa9-python3.6-pythonix-0.1.4
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-29 -> /nix/store/pb6g1yyfz35y7h3gjksy7l8m9v5rv9ir-cabal2nix-2.11.1
lrwxrwxrwx 1 zzzz users 59 22 oct.  13:13 result-30 -> /nix/store/pdm4r7psw3zm08dxzskcj2347rl6p9q7-nix-prefetch-hg
lrwxrwxrwx 1 zzzz users 56 22 oct.  13:13 result-31 -> /nix/store/ck93i2dbvzpipjzqyzx9x7h6sd6sig5k-bundix-2.3.1
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-32 -> /nix/store/f4fsgwl2n1g9w1p4zc602d2ydncgj1z0-nix-prefetch-git
lrwxrwxrwx 1 zzzz users 83 22 oct.  13:13 result-33 -> /nix/store/9cvw5m2iikf7ijij0ch59bkxqnw01qr1-perl5.28.0-FusionInventory-Agent-2.3.21
lrwxrwxrwx 1 zzzz users 56 22 oct.  13:13 result-34 -> /nix/store/3jwrclm106gz4shf07cfbvr529igk7nd-nix-du-0.2.0
lrwxrwxrwx 1 zzzz users 54 22 oct.  13:13 result-35 -> /nix/store/x57fi6h4863zbjpc58al8f2nk6xxv8dk-disnix-0.8
lrwxrwxrwx 1 zzzz users 58 22 oct.  13:13 result-36 -> /nix/store/5l7wir3mf1b8p11vhjx2dyqk0l1ai923-pypi2nix-1.8.1
lrwxrwxrwx 1 zzzz users 66 22 oct.  13:13 result-37 -> /nix/store/fqma9inav4rng9qjknir5fpmgrgbvjnb-quicklisp-to-nix-1.0.0
lrwxrwxrwx 1 zzzz users 65 22 oct.  13:13 result-38 -> /nix/store/s9x830zirqgkvwkcrh9q59pd0i1491ql-nix-serve-0.2-e4675e3
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-39 -> /nix/store/2jzgb1vxmlhafbni25c4l55w0zwmv055-nix-review-0.5.2
lrwxrwxrwx 1 zzzz users 61 22 oct.  13:13 result-3-bin -> /nix/store/z4g20w1milvwmi6y1869ji5ms6xx4ri4-dep2nix-0.0.2-bin
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-4 -> /nix/store/7dv6hnnlp3yhjbgfz0kdsxaglw4p6blq-nix-bundle-0.2.0
lrwxrwxrwx 1 zzzz users 63 22 oct.  13:13 result-5 -> /nix/store/c0nwmj72qgb3mvz1jaw0mp5ddyz30zjx-packagekit-qt-1.0.1
lrwxrwxrwx 1 zzzz users 73 22 oct.  13:13 result-6 -> /nix/store/4shfgk384dfxqy9wylnbsiq8qsv633y9-nix-binary-cache-2014-06-29-1
lrwxrwxrwx 1 zzzz users 53 22 oct.  13:13 result-7 -> /nix/store/23l27hqk6h82rcpv3ni2qbz6rhf7xggz-nix-2.1.3
lrwxrwxrwx 1 zzzz users 62 22 oct.  13:13 result-8 -> /nix/store/yk6cvpxc9gdb3vkxbllcz7zr3zmw4s6x-simple-scan-3.28.1
lrwxrwxrwx 1 zzzz users 60 22 oct.  13:13 result-9 -> /nix/store/126jwa7kgcgxw8l45pr9yvby46gv9dc4-hydra-2018-08-07
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
