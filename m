From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Thu, 16 Aug 2018 18:04:53 +0000
Message-ID: <45082.c413634306@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413634306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=cd85ec16-94eb-4e2f-8dc1-ae010d11f4b4)

Attempted: tor

Partial log (click to expand)
```
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwv3mqv8w7kp7mwmai47r3s5sqamq8kd-tor-0.3.2.10/bin
patching script interpreter paths in /nix/store/kwv3mqv8w7kp7mwmai47r3s5sqamq8kd-tor-0.3.2.10
/nix/store/kwv3mqv8w7kp7mwmai47r3s5sqamq8kd-tor-0.3.2.10/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/kwv3mqv8w7kp7mwmai47r3s5sqamq8kd-tor-0.3.2.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/w1bw1abh61wvrp14h80v1wbysp72wbdn-tor-0.3.2.10-geoip
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/w1bw1abh61wvrp14h80v1wbysp72wbdn-tor-0.3.2.10-geoip
checking for references to /build in /nix/store/w1bw1abh61wvrp14h80v1wbysp72wbdn-tor-0.3.2.10-geoip...
/nix/store/kwv3mqv8w7kp7mwmai47r3s5sqamq8kd-tor-0.3.2.10
```
