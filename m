From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nauty: 26r7 -> 26r10
Date: Thu, 17 May 2018 11:10:07 +0000
Message-ID: <40655.c389830396@nixpkgs.nixlore.dev>
In-Reply-To: <40655@nixpkgs.nixlore.dev>
References: <40655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40655#issuecomment-389830396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40655&attempt_id=7c0e7f81-8919-49a0-9f67-b34850b828bc)

Attempted: nauty

Partial log (click to expand)
```
shrinking /nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10/bin/twohamg
shrinking /nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10/bin/dretodot
shrinking /nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10/bin/copyg
shrinking /nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10/bin/hamheuristic
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10/bin
patching script interpreter paths in /nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10
/nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10/bin/configure: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10...
/nix/store/f2icw60ljw5s4nkj8hlgwxz83szfi1m7-nauty-26r10
```
