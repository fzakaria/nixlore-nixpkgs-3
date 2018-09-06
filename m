From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosegarden: 17.12.1 -> 18.06
Date: Thu, 06 Sep 2018 19:27:32 +0000
Message-ID: <46188.c419213340@nixpkgs.nixlore.dev>
In-Reply-To: <46188@nixpkgs.nixlore.dev>
References: <46188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46188#issuecomment-419213340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46188&attempt_id=e92877a6-a320-46ed-98c7-d2b3dfe6cdbb)

Attempted: rosegarden

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0n4791n38y3s4byalqr3anii57g5iw1x-rosegarden-18.06
shrinking /nix/store/0n4791n38y3s4byalqr3anii57g5iw1x-rosegarden-18.06/bin/rosegarden
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0n4791n38y3s4byalqr3anii57g5iw1x-rosegarden-18.06/bin
patching script interpreter paths in /nix/store/0n4791n38y3s4byalqr3anii57g5iw1x-rosegarden-18.06
checking for references to /build in /nix/store/0n4791n38y3s4byalqr3anii57g5iw1x-rosegarden-18.06...
postPatchMkspecs
postPatchMkspecs
/nix/store/0n4791n38y3s4byalqr3anii57g5iw1x-rosegarden-18.06
```
