From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxSVG: 1.5.11 -> 1.5.13
Date: Sat, 10 Mar 2018 02:12:33 +0000
Message-ID: <36720.c371994314@nixpkgs.nixlore.dev>
In-Reply-To: <36720@nixpkgs.nixlore.dev>
References: <36720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36720#issuecomment-371994314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36720&attempt_id=b5bc2991-dcb4-42b3-9f7d-3f76a1ed1afe)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13
shrinking /nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13/bin/svgview
shrinking /nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13/lib/libwxsvg.so.3.10.5
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13/lib  /nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13/bin 
patching script interpreter paths in /nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13
checking for references to /tmp/nix-build-wxSVG-1.5.13.drv-0 in /nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13...
/nix/store/bx6ngfgmncjjv3m91h1d950qvwb902kl-wxSVG-1.5.13
```
