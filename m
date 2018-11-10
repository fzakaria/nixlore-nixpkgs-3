From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.2-P2 -> 9.12.3
Date: Sat, 10 Nov 2018 16:54:15 +0000
Message-ID: <50189.c437598014@nixpkgs.nixlore.dev>
In-Reply-To: <50189@nixpkgs.nixlore.dev>
References: <50189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50189#issuecomment-437598014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50189&attempt_id=15330208-149a-460e-87d9-c1ce612eb593)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/r02yshlbxja6jis5vldgzagq53yz4wm2-bind-9.12.3-dnsutils/bin
patching script interpreter paths in /nix/store/r02yshlbxja6jis5vldgzagq53yz4wm2-bind-9.12.3-dnsutils
checking for references to /build in /nix/store/r02yshlbxja6jis5vldgzagq53yz4wm2-bind-9.12.3-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/wkqg6s33xchfzkxzji936x1hkg16299c-bind-9.12.3-host
shrinking /nix/store/wkqg6s33xchfzkxzji936x1hkg16299c-bind-9.12.3-host/bin/host
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkqg6s33xchfzkxzji936x1hkg16299c-bind-9.12.3-host/bin
patching script interpreter paths in /nix/store/wkqg6s33xchfzkxzji936x1hkg16299c-bind-9.12.3-host
checking for references to /build in /nix/store/wkqg6s33xchfzkxzji936x1hkg16299c-bind-9.12.3-host...
/nix/store/lnsx2ysl35wqzlyrspldjcd4jj7s614k-bind-9.12.3
```
