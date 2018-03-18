From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Sun, 18 Mar 2018 19:51:18 +0000
Message-ID: <37219.c374038898@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-374038898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=9f2ac7d6-8427-42d3-ae91-566f105f15e5)

Attempted: mercurial

Partial log (click to expand)
```
cannot build derivation '/nix/store/s263dynfqllqj20acq06f0nkkcdmhi2k-docbook2X-0.8.8.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/2s96mn2y1jj002dpmpvmwpl5df446qnm-python2.7-funcsigs-1.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/jy7ma6qajbl7dck9k4kbr4xzrmlh5dzr-git-2.16.2.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/lrr06z4adpisppq0w9yc2l8qmpzw7a0n-python2.7-mock-2.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/rvq1p804b2qv9n00v2cxs3v8k8yscxnb-python2.7-pytest-3.4.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/sfxbkmmy06g3h9h0imm0mmf5nsq5mv07-python2.7-geventhttpclient-1.3.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/iwddfg1ymxbpcc8v6wp4ssim1b5y72l4-python2.7-dulwich-0.18.6.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/72lp28srfqbj47pd9ldgywz35q4g3lcj-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/libb4wwbyj9w8yi6wi2my6nvgq868b21-mercurial-4.5.2.drv': 11 dependencies couldn't be built
error: build of '/nix/store/libb4wwbyj9w8yi6wi2my6nvgq868b21-mercurial-4.5.2.drv' failed
```
