From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.24.0 -> 0.24.2
Date: Tue, 24 Jul 2018 12:50:27 +0000
Message-ID: <44054.c407395051@nixpkgs.nixlore.dev>
In-Reply-To: <44054@nixpkgs.nixlore.dev>
References: <44054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44054#issuecomment-407395051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44054&attempt_id=c1d0c342-62c5-405e-a8ad-3c9b85e91fd4)

Attempted: pony-stable

Partial log (click to expand)
```
mkdir -p /nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4/bin
cp build/release/stable /nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4
shrinking /nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4/bin/stable
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4/bin
patching script interpreter paths in /nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4
checking for references to /build in /nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4...
/nix/store/cha8zwdxg54xzwzbshizvvz6701ssljb-pony-stable-0.1.4
```
