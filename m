From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daq: 2.0.6 -> 2.2.2
Date: Mon, 26 Feb 2018 09:51:48 +0000
Message-ID: <35605.c368446268@nixpkgs.nixlore.dev>
In-Reply-To: <35605@nixpkgs.nixlore.dev>
References: <35605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35605#issuecomment-368446268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35605&attempt_id=82439ad8-ca31-4b7e-ae82-a2e27af521bc)

Partial log (click to expand)
```
shrinking /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2/lib/daq/daq_dump.so
shrinking /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2/lib/daq/daq_afpacket.so
shrinking /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2/lib/daq/daq_pcap.so
shrinking /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2/lib/libdaq.so.4.0.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2/lib  /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2/bin 
patching script interpreter paths in /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2
/nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2/bin/daq-modules-config: interpreter directive changed from " /bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-daq-2.2.2.drv-0 in /nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2...
/nix/store/k309zjlgh7pn9h1gpzf5rrmnxzmfifil-daq-2.2.2
```
