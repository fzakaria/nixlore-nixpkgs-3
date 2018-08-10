From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.3 -> 1.12.4
Date: Fri, 10 Aug 2018 08:12:23 +0000
Message-ID: <44751.c412010349@nixpkgs.nixlore.dev>
In-Reply-To: <44751@nixpkgs.nixlore.dev>
References: <44751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44751#issuecomment-412010349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44751&attempt_id=956686f5-c365-477b-9a05-36a351a551cb)

Attempted: liferea

Partial log (click to expand)
```
Wrapping program /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4/bin/liferea
shrinking RPATHs of ELF executables and libraries in /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4
shrinking /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4/bin/.liferea-wrapped
shrinking /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4/lib/liferea/web-extension/liblifereawebextension.so
gzipping man pages under /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4/lib  /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4/bin
patching script interpreter paths in /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4
/nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4/bin/.liferea-add-feed-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k01byrv3rj2slldl2nhad9sifs2iq32m-liferea-1.12.4...
```
