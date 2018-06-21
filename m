From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.4.1 -> 10.5.0
Date: Thu, 21 Jun 2018 13:24:22 +0000
Message-ID: <42328.c399102178@nixpkgs.nixlore.dev>
In-Reply-To: <42328@nixpkgs.nixlore.dev>
References: <42328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42328#issuecomment-399102178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42328&attempt_id=05c03911-b6ea-4ae6-915e-64339da972d2)

Attempted: nodejs-10_x

Partial log (click to expand)
```
│              Try running with sudo or get access              │
│             to the local update config store via              │
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
gzipping man pages under /nix/store/y91pl2rkkrdvjnyxkpv7d1yhv1fbhfb0-nodejs-10.5.0/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y91pl2rkkrdvjnyxkpv7d1yhv1fbhfb0-nodejs-10.5.0/lib  /nix/store/y91pl2rkkrdvjnyxkpv7d1yhv1fbhfb0-nodejs-10.5.0/bin
patching script interpreter paths in /nix/store/y91pl2rkkrdvjnyxkpv7d1yhv1fbhfb0-nodejs-10.5.0
/nix/store/y91pl2rkkrdvjnyxkpv7d1yhv1fbhfb0-nodejs-10.5.0
```
