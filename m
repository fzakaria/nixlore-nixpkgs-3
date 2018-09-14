From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.grv: fix darwin build by using go 1.9
Date: Fri, 14 Sep 2018 21:18:24 +0000
Message-ID: <46664.c421487010@nixpkgs.nixlore.dev>
In-Reply-To: <46664@nixpkgs.nixlore.dev>
References: <46664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46664#issuecomment-421487010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46664&attempt_id=b786e8ff-0de2-44c3-ab15-31c6ecd6489e)

Attempted: gitAndTools.grv

Partial log (click to expand)
```
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
find: '/nix/store/a93rcz47invihycifllaam9lx0l812sh-grv-0.2.0': No such file or directory
/nix/store/mvwqzxryg44x7kq6idgaqy3wnf2a6y6n-grv-0.2.0-bin
```
