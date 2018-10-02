From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2svn: 2.4.0 -> 2.5.0
Date: Tue, 02 Oct 2018 07:09:39 +0000
Message-ID: <47635.c426171521@nixpkgs.nixlore.dev>
In-Reply-To: <47635@nixpkgs.nixlore.dev>
References: <47635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47635#issuecomment-426171521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47635&attempt_id=32512910-a496-4631-9afe-3ce6d928a080)

Attempted: cvs2svn

Partial log (click to expand)
```
/build/cvs2svn-2.5.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0/lib  /nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0/bin
patching script interpreter paths in /nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0
checking for references to /build in /nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0...
wrapping `/nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0/bin/.cvs2git-wrapped'...
wrapping `/nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0/bin/.cvs2svn-wrapped'...
wrapping `/nix/store/3kf6l6a3lhxhnqf170z6dvcacp470c7d-cvs2svn-2.5.0/bin/.cvs2bzr-wrapped'...
```
