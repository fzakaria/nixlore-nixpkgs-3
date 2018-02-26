From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daq: 2.0.6 -> 2.2.2
Date: Mon, 26 Feb 2018 07:16:32 +0000
Message-ID: <35605.c368410638@nixpkgs.nixlore.dev>
In-Reply-To: <35605@nixpkgs.nixlore.dev>
References: <35605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35605#issuecomment-368410638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35605&attempt_id=26b7da53-8b98-472f-918f-b92dac7ee717)

Partial log (click to expand)
```
shrinking /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2/lib/daq/daq_pcap.so
shrinking /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2/lib/daq/daq_afpacket.so
shrinking /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2/lib/libsfbpf.so.0.0.1
shrinking /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2/lib/libdaq.so.4.0.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2/lib  /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2/bin
patching script interpreter paths in /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2
/nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2/bin/daq-modules-config: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2...
/nix/store/hh1ws619mpw914shs5drdkzdxanq9brr-daq-2.2.2
```
