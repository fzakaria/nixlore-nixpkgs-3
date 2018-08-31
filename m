From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 18.08 -> 18.08.14
Date: Fri, 31 Aug 2018 13:12:52 +0000
Message-ID: <45862.c417659725@nixpkgs.nixlore.dev>
In-Reply-To: <45862@nixpkgs.nixlore.dev>
References: <45862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45862#issuecomment-417659725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45862&attempt_id=9aaa6abb-1992-4b0f-a0bd-3b3149d7723e)

Attempted: shotcut

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vdnl503w1zj366b54vfmg3788jy96pdx-shotcut-18.08.14
shrinking /nix/store/vdnl503w1zj366b54vfmg3788jy96pdx-shotcut-18.08.14/bin/.shotcut-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vdnl503w1zj366b54vfmg3788jy96pdx-shotcut-18.08.14/bin
patching script interpreter paths in /nix/store/vdnl503w1zj366b54vfmg3788jy96pdx-shotcut-18.08.14
/nix/store/vdnl503w1zj366b54vfmg3788jy96pdx-shotcut-18.08.14/share/shotcut/qml/export-edl/rebuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vdnl503w1zj366b54vfmg3788jy96pdx-shotcut-18.08.14...
postPatchMkspecs
postPatchMkspecs
/nix/store/vdnl503w1zj366b54vfmg3788jy96pdx-shotcut-18.08.14
```
