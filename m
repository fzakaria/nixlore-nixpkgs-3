From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aircrack-ng: 1.2-rc4 -> 1.2
Date: Wed, 16 May 2018 12:56:15 +0000
Message-ID: <40590.c389508455@nixpkgs.nixlore.dev>
In-Reply-To: <40590@nixpkgs.nixlore.dev>
References: <40590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40590#issuecomment-389508455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40590&attempt_id=a9710392-804d-4bee-8819-eeac13a91757)

Attempted: aircrack-ng

Partial log (click to expand)
```
shrinking /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/sbin/airventriloquist-ng
gzipping man pages under /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/libexec  /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/bin  /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/sbin
patching script interpreter paths in /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2
/nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/sbin/airmon-ng: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/sbin/airodump-ng-oui-update: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2...
moving /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/sbin/* to /nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2/bin
/nix/store/6z0r6bzgwgr2wi3kqi19qyv36cvfd9nc-aircrack-ng-1.2
```
