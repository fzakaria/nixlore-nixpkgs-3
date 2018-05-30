From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.0.0 -> 10.3.0
Date: Wed, 30 May 2018 02:48:26 +0000
Message-ID: <41172.c393013275@nixpkgs.nixlore.dev>
In-Reply-To: <41172@nixpkgs.nixlore.dev>
References: <41172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41172#issuecomment-393013275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41172&attempt_id=5e42cb02-9b6a-41d0-88a8-78d56eaf753a)

Attempted: nodejs-10_x

Partial log (click to expand)
```
│              Try running with sudo or get access              │
│             to the local update config store via              │
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
gzipping man pages under /nix/store/s58ia6dyl44xpb550icz1qwxfl416hnv-nodejs-10.3.0/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s58ia6dyl44xpb550icz1qwxfl416hnv-nodejs-10.3.0/lib  /nix/store/s58ia6dyl44xpb550icz1qwxfl416hnv-nodejs-10.3.0/bin
patching script interpreter paths in /nix/store/s58ia6dyl44xpb550icz1qwxfl416hnv-nodejs-10.3.0
/nix/store/s58ia6dyl44xpb550icz1qwxfl416hnv-nodejs-10.3.0
```
