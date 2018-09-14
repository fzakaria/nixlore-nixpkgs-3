From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whipper: replace morituri
Date: Fri, 14 Sep 2018 18:44:49 +0000
Message-ID: <46609.c421449978@nixpkgs.nixlore.dev>
In-Reply-To: <46609@nixpkgs.nixlore.dev>
References: <46609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46609#issuecomment-421449978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46609&attempt_id=9935deab-797a-49ad-b5b9-5526198a1b77)

Attempted: accuraterip-checksum, whipper

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bf8vwjqd36wk4wix1i4caz1dak9pqzk9-whipper-0.7.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bf8vwjqd36wk4wix1i4caz1dak9pqzk9-whipper-0.7.0/lib  /nix/store/bf8vwjqd36wk4wix1i4caz1dak9pqzk9-whipper-0.7.0/bin
patching script interpreter paths in /nix/store/bf8vwjqd36wk4wix1i4caz1dak9pqzk9-whipper-0.7.0
checking for references to /build in /nix/store/bf8vwjqd36wk4wix1i4caz1dak9pqzk9-whipper-0.7.0...
wrapping `/nix/store/bf8vwjqd36wk4wix1i4caz1dak9pqzk9-whipper-0.7.0/bin/whipper'...
/nix/store/qjbm2z764nygfr1sl89m832pccjjk3av-accuraterip-checksum-1.5
/nix/store/bf8vwjqd36wk4wix1i4caz1dak9pqzk9-whipper-0.7.0
```
