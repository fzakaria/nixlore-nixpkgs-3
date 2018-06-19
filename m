From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: available on the other UNIX-like platforms
Date: Tue, 19 Jun 2018 13:02:51 +0000
Message-ID: <42232.c398390867@nixpkgs.nixlore.dev>
In-Reply-To: <42232@nixpkgs.nixlore.dev>
References: <42232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42232#issuecomment-398390867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42232&attempt_id=667b018a-935d-42ca-a9bc-42b000978cb1)

Attempted: lf

Partial log (click to expand)
```
/private/tmp/nix-build-lf-5.drv-0/go/src/github.com/gokcehan/lf
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z6qvansbswsz1iwylap6fldqcdfgj58z-lf-5-bin/bin
patching script interpreter paths in /nix/store/z6qvansbswsz1iwylap6fldqcdfgj58z-lf-5-bin
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/z6p4am5bx1132r12ip29fn101b3y2lsc-lf-5
/nix/store/z6p4am5bx1132r12ip29fn101b3y2lsc-lf-5/share/go/src/github.com/gokcehan/lf/gen/docstring.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/z6p4am5bx1132r12ip29fn101b3y2lsc-lf-5/share/go/src/github.com/gokcehan/lf/gen/xbuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
/nix/store/z6qvansbswsz1iwylap6fldqcdfgj58z-lf-5-bin
```
