From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-cacher-ng: 3.1 -> 3.2
Date: Tue, 25 Sep 2018 13:51:52 +0000
Message-ID: <47318.c424351553@nixpkgs.nixlore.dev>
In-Reply-To: <47318@nixpkgs.nixlore.dev>
References: <47318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47318#issuecomment-424351553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47318&attempt_id=dfa5c2fb-4bd8-40cb-aad7-d591ff873955)

Attempted: apt-cacher-ng

Partial log (click to expand)
```
shrinking /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/lib/apt-cacher-ng/acngtool
shrinking /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/lib/apt-cacher-ng/acngfs
shrinking /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/lib/apt-cacher-ng/in.acng
gzipping man pages under /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/lib  /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/sbin
patching script interpreter paths in /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2
checking for references to /build in /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2...
moving /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/sbin/* to /nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2/bin
/nix/store/gwcpkhsjf75smfq1hf00z7vnaic4422a-apt-cacher-ng-3.2
```
