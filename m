From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: Switch over to git branch (GCC7 fix)
Date: Fri, 23 Feb 2018 11:30:05 +0000
Message-ID: <35389.c367984822@nixpkgs.nixlore.dev>
In-Reply-To: <35389@nixpkgs.nixlore.dev>
References: <35389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35389#issuecomment-367984822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35389&attempt_id=5f417699-b123-4318-b984-6a92dc2b806c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2
shrinking /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2/bin/oathtool
shrinking /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2/lib/liboath.so.0.1.3
shrinking /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2/lib/security/pam_oath.so
gzipping man pages under /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2/lib  /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2/bin 
patching script interpreter paths in /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2
checking for references to /tmp/nix-build-oath-toolkit-2.6.2.drv-0 in /nix/store/429s1inb5zzaxwwqyy1558vhixnz2v4r-oath-toolkit-2.6.2...
```
