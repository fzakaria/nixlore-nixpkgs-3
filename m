From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikmod: 3.2.6 -> 3.2.8
Date: Tue, 20 Feb 2018 19:36:25 +0000
Message-ID: <35234.c367093539@nixpkgs.nixlore.dev>
In-Reply-To: <35234@nixpkgs.nixlore.dev>
References: <35234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35234#issuecomment-367093539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35234&attempt_id=7314192c-5581-4a86-aa00-dd2523cce70d)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-mikmod-3.2.8.drv-0/mikmod-3.2.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l3g9880li4wrqyni2rkbdx1mi0s6kn7h-mikmod-3.2.8
shrinking /nix/store/l3g9880li4wrqyni2rkbdx1mi0s6kn7h-mikmod-3.2.8/bin/mikmod
gzipping man pages under /nix/store/l3g9880li4wrqyni2rkbdx1mi0s6kn7h-mikmod-3.2.8/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l3g9880li4wrqyni2rkbdx1mi0s6kn7h-mikmod-3.2.8/bin 
patching script interpreter paths in /nix/store/l3g9880li4wrqyni2rkbdx1mi0s6kn7h-mikmod-3.2.8
checking for references to /tmp/nix-build-mikmod-3.2.8.drv-0 in /nix/store/l3g9880li4wrqyni2rkbdx1mi0s6kn7h-mikmod-3.2.8...
/nix/store/l3g9880li4wrqyni2rkbdx1mi0s6kn7h-mikmod-3.2.8
```
