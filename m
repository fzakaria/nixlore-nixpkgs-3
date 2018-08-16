From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: vendor debian patches
Date: Thu, 16 Aug 2018 01:56:21 +0000
Message-ID: <45097.c413397810@nixpkgs.nixlore.dev>
In-Reply-To: <45097@nixpkgs.nixlore.dev>
References: <45097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45097#issuecomment-413397810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45097&attempt_id=09d989f8-6703-4328-aa49-65d53a765ee7)

Attempted: p7zip

Partial log (click to expand)
```
shrinking /nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02/lib/p7zip/Codecs/Rar.so
gzipping man pages under /nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02/lib  /nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02/bin
patching script interpreter paths in /nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02
/nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02/bin/7zr: interpreter directive changed from " /bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02/bin/7za: interpreter directive changed from " /bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02/bin/7z: interpreter directive changed from " /bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02...
/nix/store/qwpjbmwn01n3ik1pvr8kwj19j5jm2c57-p7zip-16.02
```
