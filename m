From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.8 -> 1.9
Date: Thu, 15 Mar 2018 17:15:59 +0000
Message-ID: <37125.c373454572@nixpkgs.nixlore.dev>
In-Reply-To: <37125@nixpkgs.nixlore.dev>
References: <37125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37125#issuecomment-373454572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37125&attempt_id=15448ad3-cbe5-4e6c-b266-a3974ecf066e)

Attempted: time

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 ./doc/time.info '/nix/store/n7qc7s0q7mfaibp8rrwh62dadn4gar7f-time-1.9/share/info'
make[2]: Leaving directory '/build/time-1.9'
make[1]: Leaving directory '/build/time-1.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n7qc7s0q7mfaibp8rrwh62dadn4gar7f-time-1.9
shrinking /nix/store/n7qc7s0q7mfaibp8rrwh62dadn4gar7f-time-1.9/bin/time
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7qc7s0q7mfaibp8rrwh62dadn4gar7f-time-1.9/bin
patching script interpreter paths in /nix/store/n7qc7s0q7mfaibp8rrwh62dadn4gar7f-time-1.9
checking for references to /build in /nix/store/n7qc7s0q7mfaibp8rrwh62dadn4gar7f-time-1.9...
```
