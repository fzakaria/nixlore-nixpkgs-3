From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.6.0 -> 1.6.1
Date: Sat, 31 Mar 2018 08:20:23 +0000
Message-ID: <38192.c377676091@nixpkgs.nixlore.dev>
In-Reply-To: <38192@nixpkgs.nixlore.dev>
References: <38192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38192#issuecomment-377676091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38192&attempt_id=170e480e-abcc-4163-aa1a-c78859167f70)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1/bin/dhtchat
shrinking /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1/bin/dhtnode
shrinking /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1/bin/dhtscanner
shrinking /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1/lib  /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1/bin
patching script interpreter paths in /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1
checking for references to /tmp/nix-build-opendht-1.6.1.drv-0 in /nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1...
/nix/store/8ma5flfjdkb4gs01vyc35mfmi2rzmm12-opendht-1.6.1
```
