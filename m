From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 5.0.0 -> 5.1.0
Date: Thu, 19 Jul 2018 19:32:32 +0000
Message-ID: <43826.c406389148@nixpkgs.nixlore.dev>
In-Reply-To: <43826@nixpkgs.nixlore.dev>
References: <43826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43826#issuecomment-406389148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43826&attempt_id=a5973f43-1f0f-4382-9c64-1b7726735edd)

Attempted: mattermost

Partial log (click to expand)
```
shrinking /nix/store/155ajw47qz2793nr6clx6xx4d22q5zg6-mattermost-server-5.1.0-bin/bin/mattermost
shrinking /nix/store/155ajw47qz2793nr6clx6xx4d22q5zg6-mattermost-server-5.1.0-bin/bin/platform
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/155ajw47qz2793nr6clx6xx4d22q5zg6-mattermost-server-5.1.0-bin/bin
patching script interpreter paths in /nix/store/155ajw47qz2793nr6clx6xx4d22q5zg6-mattermost-server-5.1.0-bin
checking for references to /build in /nix/store/155ajw47qz2793nr6clx6xx4d22q5zg6-mattermost-server-5.1.0-bin...
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
building '/nix/store/h2z0803yfxms6ry57bj33fzprv30kj63-mattermost-5.1.0.drv'...
created 6 symlinks in user environment
/nix/store/b39n85nvsfdavw18xma4dxfc6d2cmwzf-mattermost-5.1.0
```
