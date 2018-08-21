From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.7.0 -> 10.9.0
Date: Tue, 21 Aug 2018 19:52:34 +0000
Message-ID: <45172.c414800177@nixpkgs.nixlore.dev>
In-Reply-To: <45172@nixpkgs.nixlore.dev>
References: <45172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45172#issuecomment-414800177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45172&attempt_id=2ccc6655-8ba5-4b20-bf2b-025baa651778)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0
shrinking /nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0/bin/node
gzipping man pages under /nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0/bin
patching script interpreter paths in /nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0
checking for references to /build in /nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0...
/nix/store/s22kljphymxg43g4amnb1xbz04ak4k3h-nodejs-slim-10.9.0
```
