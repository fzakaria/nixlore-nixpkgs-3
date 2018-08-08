From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.4 -> 0.1.6
Date: Wed, 08 Aug 2018 12:01:41 +0000
Message-ID: <44715.c411381347@nixpkgs.nixlore.dev>
In-Reply-To: <44715@nixpkgs.nixlore.dev>
References: <44715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44715#issuecomment-411381347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44715&attempt_id=763cbee1-d791-424b-a372-2aebe949aaba)

Attempted: pony-stable

Partial log (click to expand)
```
mkdir -p /nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6/bin
cp build/release/stable /nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6
shrinking /nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6/bin/stable
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6/bin
patching script interpreter paths in /nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6
checking for references to /build in /nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6...
/nix/store/7xaq91v6nbm7syxcghm5dwp0aybkmc2c-pony-stable-0.1.6
```
