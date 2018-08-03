From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.1 -> 1.15.2
Date: Fri, 03 Aug 2018 22:36:51 +0000
Message-ID: <44431.c410393533@nixpkgs.nixlore.dev>
In-Reply-To: <44431@nixpkgs.nixlore.dev>
References: <44431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44431#issuecomment-410393533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44431&attempt_id=589c5602-b774-4cef-ad25-0a7f62283e61)

Attempted: nginxMainline

Partial log (click to expand)
```
        || mkdir -p '/nix/store/z7a3djcbwfyrk980madrcjb47v9f6x96-nginx-1.15.2/logs'
test -d '/nix/store/z7a3djcbwfyrk980madrcjb47v9f6x96-nginx-1.15.2/html' \
        || cp -R html '/nix/store/z7a3djcbwfyrk980madrcjb47v9f6x96-nginx-1.15.2'
test -d '/nix/store/z7a3djcbwfyrk980madrcjb47v9f6x96-nginx-1.15.2/logs' \
        || mkdir -p '/nix/store/z7a3djcbwfyrk980madrcjb47v9f6x96-nginx-1.15.2/logs'
make[1]: Leaving directory '/private/tmp/nix-build-nginx-1.15.2.drv-0/nginx-1.15.2'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7a3djcbwfyrk980madrcjb47v9f6x96-nginx-1.15.2/bin
patching script interpreter paths in /nix/store/z7a3djcbwfyrk980madrcjb47v9f6x96-nginx-1.15.2
```
