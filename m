From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.7.6 -> 0.8.4
Date: Thu, 18 Oct 2018 14:01:55 +0000
Message-ID: <48660.c431020575@nixpkgs.nixlore.dev>
In-Reply-To: <48660@nixpkgs.nixlore.dev>
References: <48660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48660#issuecomment-431020575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48660&attempt_id=3ff51e09-1176-4b4f-9ca8-cdb9da97d62d)

Attempted: libssh

Partial log (click to expand)
```
Moving /nix/store/xx4g9x8l92yssjhhck78a9n5iv0904mn-libssh-0.8.4/lib/cmake to /nix/store/l6bsj338ndb2h3pk6dz4ivvfz6wrv287-libssh-0.8.4-dev/lib/cmake
rmdir: failed to remove '/nix/store/xx4g9x8l92yssjhhck78a9n5iv0904mn-libssh-0.8.4/lib': Directory not empty
Patching '/nix/store/l6bsj338ndb2h3pk6dz4ivvfz6wrv287-libssh-0.8.4-dev/lib/pkgconfig/libssh.pc' includedir to output /nix/store/l6bsj338ndb2h3pk6dz4ivvfz6wrv287-libssh-0.8.4-dev
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xx4g9x8l92yssjhhck78a9n5iv0904mn-libssh-0.8.4/lib
patching script interpreter paths in /nix/store/xx4g9x8l92yssjhhck78a9n5iv0904mn-libssh-0.8.4
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6bsj338ndb2h3pk6dz4ivvfz6wrv287-libssh-0.8.4-dev/lib
patching script interpreter paths in /nix/store/l6bsj338ndb2h3pk6dz4ivvfz6wrv287-libssh-0.8.4-dev
/nix/store/xx4g9x8l92yssjhhck78a9n5iv0904mn-libssh-0.8.4
```
