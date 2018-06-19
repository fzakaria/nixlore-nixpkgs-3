From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptimed: 0.4.0 -> 0.4.1
Date: Tue, 19 Jun 2018 05:57:57 +0000
Message-ID: <42207.c398283158@nixpkgs.nixlore.dev>
In-Reply-To: <42207@nixpkgs.nixlore.dev>
References: <42207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42207#issuecomment-398283158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42207&attempt_id=18fb588a-9364-4061-8409-06aae8e242ae)

Attempted: uptimed

Partial log (click to expand)
```
shrinking /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/sbin/uptimed
shrinking /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/bin/uprecords
shrinking /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/lib/libuptimed.so.0.0.0
gzipping man pages under /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/lib  /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/bin  /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/sbin
patching script interpreter paths in /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1
checking for references to /build in /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1...
moving /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/sbin/* to /nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1/bin
/nix/store/z6qg92g5s2s02vlwfygl4s5y5d46rmrp-uptimed-0.4.1
```
