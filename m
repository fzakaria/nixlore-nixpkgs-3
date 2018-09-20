From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcalcli: 3.4.0 -> 4.0.0a4
Date: Thu, 20 Sep 2018 22:14:25 +0000
Message-ID: <47068.c423351511@nixpkgs.nixlore.dev>
In-Reply-To: <47068@nixpkgs.nixlore.dev>
References: <47068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47068#issuecomment-423351511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47068&attempt_id=b463a787-03ba-4436-8bd3-92bf471b769c)

Attempted: gcalcli

Partial log (click to expand)
```
Successfully installed gcalcli-4.0.0a4
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b6rasds2nwbyzfaj9hgiqk46vfyij7p0-gcalcli-4.0.0a4
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6rasds2nwbyzfaj9hgiqk46vfyij7p0-gcalcli-4.0.0a4/lib  /nix/store/b6rasds2nwbyzfaj9hgiqk46vfyij7p0-gcalcli-4.0.0a4/bin
patching script interpreter paths in /nix/store/b6rasds2nwbyzfaj9hgiqk46vfyij7p0-gcalcli-4.0.0a4
checking for references to /build in /nix/store/b6rasds2nwbyzfaj9hgiqk46vfyij7p0-gcalcli-4.0.0a4...
wrapping `/nix/store/b6rasds2nwbyzfaj9hgiqk46vfyij7p0-gcalcli-4.0.0a4/bin/gcalcli'...
/nix/store/b6rasds2nwbyzfaj9hgiqk46vfyij7p0-gcalcli-4.0.0a4
```
