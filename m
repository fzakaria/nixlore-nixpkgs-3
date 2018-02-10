From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: init at 1.5.0
Date: Sat, 10 Feb 2018 20:06:55 +0000
Message-ID: <34815.c364686685@nixpkgs.nixlore.dev>
In-Reply-To: <34815@nixpkgs.nixlore.dev>
References: <34815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34815#issuecomment-364686685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34815&attempt_id=8cb000e1-1255-4397-ade9-b03c037e303c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3ajc7zzdk0k42zrbniszxw2xwdsqcvx0-ghostwriter-1.5.0
shrinking /nix/store/3ajc7zzdk0k42zrbniszxw2xwdsqcvx0-ghostwriter-1.5.0/bin/ghostwriter
gzipping man pages under /nix/store/3ajc7zzdk0k42zrbniszxw2xwdsqcvx0-ghostwriter-1.5.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3ajc7zzdk0k42zrbniszxw2xwdsqcvx0-ghostwriter-1.5.0/bin
patching script interpreter paths in /nix/store/3ajc7zzdk0k42zrbniszxw2xwdsqcvx0-ghostwriter-1.5.0
checking for references to /build in /nix/store/3ajc7zzdk0k42zrbniszxw2xwdsqcvx0-ghostwriter-1.5.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/3ajc7zzdk0k42zrbniszxw2xwdsqcvx0-ghostwriter-1.5.0
```
