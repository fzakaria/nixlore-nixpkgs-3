From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.9 -> 2.4.10
Date: Sat, 31 Mar 2018 16:58:16 +0000
Message-ID: <38237.c377707345@nixpkgs.nixlore.dev>
In-Reply-To: <38237@nixpkgs.nixlore.dev>
References: <38237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38237#issuecomment-377707345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38237&attempt_id=06f763be-0986-4942-bbaf-f299fb2512f7)

Attempted: igv

Partial log (click to expand)
```
'igv.sh' -> '/nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10/share/igv.sh'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10/bin
patching script interpreter paths in /nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10
/nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10...
/nix/store/171fy8d969ynn0m74xi7dxvrbv9di37z-igv-2.4.10
```
