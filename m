From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: init 0.1.5
Date: Tue, 21 Aug 2018 16:54:20 +0000
Message-ID: <45431.c414745024@nixpkgs.nixlore.dev>
In-Reply-To: <45431@nixpkgs.nixlore.dev>
References: <45431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45431#issuecomment-414745024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45431&attempt_id=951d4b7d-b478-496a-a1cf-c44bb1013d45)

Attempted: tootle

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/88zvzh1ffs3kbavp5p1j1pba9zi45j8k-tootle-0.1.5/bin/com.github.bleakgrey.tootle
shrinking RPATHs of ELF executables and libraries in /nix/store/88zvzh1ffs3kbavp5p1j1pba9zi45j8k-tootle-0.1.5
shrinking /nix/store/88zvzh1ffs3kbavp5p1j1pba9zi45j8k-tootle-0.1.5/bin/.com.github.bleakgrey.tootle-wrapped
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/88zvzh1ffs3kbavp5p1j1pba9zi45j8k-tootle-0.1.5/bin
patching script interpreter paths in /nix/store/88zvzh1ffs3kbavp5p1j1pba9zi45j8k-tootle-0.1.5
checking for references to /build in /nix/store/88zvzh1ffs3kbavp5p1j1pba9zi45j8k-tootle-0.1.5...
/nix/store/88zvzh1ffs3kbavp5p1j1pba9zi45j8k-tootle-0.1.5
```
