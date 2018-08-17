From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: Add patch for stripping authkey whitespaces
Date: Fri, 17 Aug 2018 11:08:24 +0000
Message-ID: <45226.c413832934@nixpkgs.nixlore.dev>
In-Reply-To: <45226@nixpkgs.nixlore.dev>
References: <45226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45226#issuecomment-413832934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45226&attempt_id=4b195117-8740-4a93-977a-f893fe7e4dc8)

Attempted: cfssl

Partial log (click to expand)
```
shrinking /nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin/bin/cfssl-certinfo
shrinking /nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin/bin/maclient
shrinking /nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin/bin/mkbundle
shrinking /nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin/bin/cfssl-scan
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin/bin
patching script interpreter paths in /nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin
checking for references to /build in /nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/f4dvfqymdbwl66z6qiqch623an84fw4n-cfssl-1.3.2-bin
```
