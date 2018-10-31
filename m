From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl updated, tested on nixos x86_64
Date: Wed, 31 Oct 2018 23:07:03 +0000
Message-ID: <49558.c434877781@nixpkgs.nixlore.dev>
In-Reply-To: <49558@nixpkgs.nixlore.dev>
References: <49558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49558#issuecomment-434877781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49558&attempt_id=a1d0af83-0eb2-4336-9b6d-b403d6310acc)

Attempted: maxima

Partial log (click to expand)
```
gzipping man pages under /nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/lib  /nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/libexec  /nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0
/nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0...
/nix/store/1dpya88s82gpjlprkmkncx3fh97sni2j-maxima-5.41.0
```
