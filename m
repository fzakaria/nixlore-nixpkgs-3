From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.6.0 -> 10.7.0
Date: Fri, 03 Aug 2018 02:43:57 +0000
Message-ID: <44153.c410127651@nixpkgs.nixlore.dev>
In-Reply-To: <44153@nixpkgs.nixlore.dev>
References: <44153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44153#issuecomment-410127651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44153&attempt_id=2ba042e1-513f-476c-9089-777abb011c22)

Attempted: nodejs-10_x

Partial log (click to expand)
```
│              Try running with sudo or get access              │
│             to the local update config store via              │
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
gzipping man pages under /nix/store/32dkgyj0k8x2p665f44x1xwi2fdh69jr-nodejs-10.7.0/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/32dkgyj0k8x2p665f44x1xwi2fdh69jr-nodejs-10.7.0/lib  /nix/store/32dkgyj0k8x2p665f44x1xwi2fdh69jr-nodejs-10.7.0/bin
patching script interpreter paths in /nix/store/32dkgyj0k8x2p665f44x1xwi2fdh69jr-nodejs-10.7.0
/nix/store/32dkgyj0k8x2p665f44x1xwi2fdh69jr-nodejs-10.7.0
```
