From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: either fix or disable tests
Date: Tue, 17 Jul 2018 05:10:27 +0000
Message-ID: <43624.c405461292@nixpkgs.nixlore.dev>
In-Reply-To: <43624@nixpkgs.nixlore.dev>
References: <43624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43624#issuecomment-405461292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43624&attempt_id=24a96d3a-a654-41dd-a7c6-447f0d7b04e1)

Attempted: git, gvfs, ilmbase, librdf, mdds, neon, neon_0_29, ruby

Partial log (click to expand)
```
/nix/store/cd2bg0zccy6yfx4w5j42zr2wf9nmrsx3-gvfs-1.36.2/bin/gvfs-less: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-gvfs-1.36.2.drv-0 in /nix/store/cd2bg0zccy6yfx4w5j42zr2wf9nmrsx3-gvfs-1.36.2...
/nix/store/jppinsj0g2fq72nlxm00hbmkin6y5slm-git-2.17.1
/nix/store/cd2bg0zccy6yfx4w5j42zr2wf9nmrsx3-gvfs-1.36.2
/nix/store/fvf6z3k5k68050fnhp1zcn04wjxiq2ga-ilmbase-2.2.1
/nix/store/rwqf1014cgk83k3w12ihynnn3kdr68c9-liblrdf-0.5.0
/nix/store/sxngwjb5agnn1xqivyikbxbbg397dang-mdds-1.3.1
/nix/store/3a5hxrnmy9ypnl0vfak08c1bbps1h9lq-neon-0.30.2
/nix/store/klcprpmd7064nwxjilk2ydh77sjjdh7c-neon-0.29.6
/nix/store/f3svdpbdciz3c91nc8bj8qi0adc6p5zl-ruby-2.4.4
```
