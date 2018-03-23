From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 19:34:18 +0000
Message-ID: <37672.c375775923@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375775923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=f7f9cb69-204e-4046-8976-34f2e4768086)

Attempted: git, gitMinimal, gitFull

Partial log (click to expand)
```
cannot build derivation '/nix/store/7ggxx0c77izswvia7h0k4c10dxy34psm-opensp-1.5.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ajqvshxa107a9zbqcapngdid8p2ax89x-serf-1.3.9.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/9grxwpdqckaw7vlzymarx0li9v7gv9zg-docbook2X-0.8.8.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/byvw7zapjkvvbm622f0y7p0rx3ixzdfi-libXrender-0.9.10.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/caiwlplypy9aafahq1ncpf3j89rf3wzm-subversion-1.9.7.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/c80d3mq164l0c7azk1gcan56frxa57zf-git-2.16.3.drv': 33 dependencies couldn't be built
cannot build derivation '/nix/store/kizbnv0vpsd80vk3yz0s74h1qfhn097b-libXft-2.3.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/m62y3knri56hfm4iy7vhaavqqgx0r9z6-tk-8.6.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/zny42iby9nppr6bcq4cw1gdh80nlyyyz-git-2.16.3.drv': 36 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1w1hqp9w8b7k8azawkzf1w3ipwspdd2w-git-2.16.3.drv', '/nix/store/c80d3mq164l0c7azk1gcan56frxa57zf-git-2.16.3.drv', '/nix/store/zny42iby9nppr6bcq4cw1gdh80nlyyyz-git-2.16.3.drv' failed
```
