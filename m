From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 6.14.2 -> 6.14.3, 8.11.2 -> 8.11.3, 9.11.1 -> 9.11.2
Date: Mon, 18 Jun 2018 09:30:46 +0000
Message-ID: <42089.c397996322@nixpkgs.nixlore.dev>
In-Reply-To: <42089@nixpkgs.nixlore.dev>
References: <42089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42089#issuecomment-397996322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42089&attempt_id=6931c8b0-ad6d-440b-967b-0d022095555f)

Attempted: nodejs-9_x

Partial log (click to expand)
```
│              Try running with sudo or get access              │
│             to the local update config store via              │
│ sudo chown -R $USER:$(id -gn $USER) /homeless-shelter/.config │
└───────────────────────────────────────────────────────────────┘
post-installation fixup
gzipping man pages under /nix/store/l4k6qw71y052shy65k6jw4gwfp7ylqpr-nodejs-9.11.2/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4k6qw71y052shy65k6jw4gwfp7ylqpr-nodejs-9.11.2/lib  /nix/store/l4k6qw71y052shy65k6jw4gwfp7ylqpr-nodejs-9.11.2/bin
patching script interpreter paths in /nix/store/l4k6qw71y052shy65k6jw4gwfp7ylqpr-nodejs-9.11.2
/nix/store/l4k6qw71y052shy65k6jw4gwfp7ylqpr-nodejs-9.11.2
```
