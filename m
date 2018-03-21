From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Wed, 21 Mar 2018 05:36:24 +0000
Message-ID: <37219.c374838102@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-374838102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=08bae34b-295b-4084-a38c-82719c7fd94b)

Attempted: mercurial

Partial log (click to expand)
```
cannot build derivation '/nix/store/vn4snfwqcq864hv96kk0a17v8269mx8f-docbook2X-0.8.8.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/2s96mn2y1jj002dpmpvmwpl5df446qnm-python2.7-funcsigs-1.0.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/hgc15rj77cypqcccflqapd8pgr6039nj-git-2.16.2.drv': 30 dependencies couldn't be built
cannot build derivation '/nix/store/lrr06z4adpisppq0w9yc2l8qmpzw7a0n-python2.7-mock-2.0.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/rvq1p804b2qv9n00v2cxs3v8k8yscxnb-python2.7-pytest-3.4.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/sfxbkmmy06g3h9h0imm0mmf5nsq5mv07-python2.7-geventhttpclient-1.3.1.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/c3m5d6hnp4qakaqwb821pdzkckc6sdc1-python2.7-dulwich-0.18.6.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/ziivl9gc198w95ks6mvaw7sx9i178vr1-python2.7-hg-git-0.8.11.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/cmgrd9r63b7bvswg24xjrkr9bap1y5hm-mercurial-4.5.2.drv': 11 dependencies couldn't be built
error: build of '/nix/store/cmgrd9r63b7bvswg24xjrkr9bap1y5hm-mercurial-4.5.2.drv' failed
```
