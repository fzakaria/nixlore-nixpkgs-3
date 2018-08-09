From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cscope: 15.8b -> 15.9
Date: Thu, 09 Aug 2018 01:27:13 +0000
Message-ID: <44788.c411607578@nixpkgs.nixlore.dev>
In-Reply-To: <44788@nixpkgs.nixlore.dev>
References: <44788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44788#issuecomment-411607578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44788&attempt_id=fdef0987-a0bd-4c22-b799-1328f650e9c5)

Attempted: cscope

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9
shrinking /nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9/bin/cscope
gzipping man pages under /nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9/libexec  /nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9/bin
patching script interpreter paths in /nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9
/nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9/libexec/cscope/cscope-indexer: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9/bin/ocs: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9...
/nix/store/5dm6sfhinpx85vqxdlm0i8zxixvx57fw-cscope-15.9
```
