From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.17.0 -> 4.18.0
Date: Fri, 17 Aug 2018 09:00:22 +0000
Message-ID: <45218.c413803367@nixpkgs.nixlore.dev>
In-Reply-To: <45218@nixpkgs.nixlore.dev>
References: <45218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45218#issuecomment-413803367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45218&attempt_id=1be3f073-98cd-4cfc-8835-a1bc4e4a7c91)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/sbin/tc
shrinking /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/sbin/rtmon
shrinking /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/sbin/ip
gzipping man pages under /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/lib  /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0
checking for references to /build in /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0...
moving /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/sbin/* to /nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0/bin
/nix/store/hzrfdwghzgq7jar94524nfn526jrzvj7-iproute2-4.18.0
```
