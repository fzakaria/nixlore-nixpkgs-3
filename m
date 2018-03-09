From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Fri, 09 Mar 2018 16:19:34 +0000
Message-ID: <36598.c371860646@nixpkgs.nixlore.dev>
In-Reply-To: <36598@nixpkgs.nixlore.dev>
References: <36598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36598#issuecomment-371860646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36598&attempt_id=874be763-3e65-4089-8b0b-1ae9460f287a)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0lrknvx2m8f3xz9sfw024764lfh7pzxf-imlib2-1.5.0/lib
patching script interpreter paths in /nix/store/0lrknvx2m8f3xz9sfw024764lfh7pzxf-imlib2-1.5.0
checking for references to /build in /nix/store/0lrknvx2m8f3xz9sfw024764lfh7pzxf-imlib2-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/k1aaiaq1faa7yhzf9p0myph0jlghyc2k-imlib2-1.5.0-dev
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1aaiaq1faa7yhzf9p0myph0jlghyc2k-imlib2-1.5.0-dev/lib  /nix/store/k1aaiaq1faa7yhzf9p0myph0jlghyc2k-imlib2-1.5.0-dev/bin
patching script interpreter paths in /nix/store/k1aaiaq1faa7yhzf9p0myph0jlghyc2k-imlib2-1.5.0-dev
/nix/store/k1aaiaq1faa7yhzf9p0myph0jlghyc2k-imlib2-1.5.0-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/7vliclns8hdpwshb0m2rhg2njhn75a5v-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/k1aaiaq1faa7yhzf9p0myph0jlghyc2k-imlib2-1.5.0-dev...
/nix/store/lbi8c3w3nc7dz2fi6s8d17k84bg49vyk-imlib2-1.5.0-bin
```
