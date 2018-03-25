From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ahoviewer: 1.4.9 -> 1.5.0; add useUnrar option
Date: Sun, 25 Mar 2018 16:05:32 +0000
Message-ID: <37657.c375981617@nixpkgs.nixlore.dev>
In-Reply-To: <37657@nixpkgs.nixlore.dev>
References: <37657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37657#issuecomment-375981617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37657&attempt_id=b315ad4d-ca79-470c-b16a-33691450dec3)

Attempted: ahoviewer

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-ahoviewer-1.5.0.drv-0/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gcx8fp8s7cbsxmqfvqqg587l6wsg056j-ahoviewer-1.5.0
shrinking /nix/store/gcx8fp8s7cbsxmqfvqqg587l6wsg056j-ahoviewer-1.5.0/bin/.ahoviewer-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gcx8fp8s7cbsxmqfvqqg587l6wsg056j-ahoviewer-1.5.0/bin
patching script interpreter paths in /nix/store/gcx8fp8s7cbsxmqfvqqg587l6wsg056j-ahoviewer-1.5.0
checking for references to /tmp/nix-build-ahoviewer-1.5.0.drv-0 in /nix/store/gcx8fp8s7cbsxmqfvqqg587l6wsg056j-ahoviewer-1.5.0...
/nix/store/gcx8fp8s7cbsxmqfvqqg587l6wsg056j-ahoviewer-1.5.0
```
