From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ne: 3.1.1 -> 3.1.2
Date: Sun, 14 Oct 2018 11:09:50 +0000
Message-ID: <48388.c429617630@nixpkgs.nixlore.dev>
In-Reply-To: <48388@nixpkgs.nixlore.dev>
References: <48388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48388#issuecomment-429617630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48388&attempt_id=e774d6f4-f644-4c07-98b0-cc982ae9d080)

Attempted: ne

Partial log (click to expand)
```
cp -pR doc/html doc/ne.txt doc/default.* README.md COPYING NEWS CHANGES /nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2/share/doc/ne
if [ -f doc/ne.pdf ]; then cp -p doc/ne.pdf /nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2/share/doc/ne ; fi
cp -p doc/ne.info.gz /nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2/share/info
install-info --dir-file=/nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2/share/info/dir /nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2/share/info/ne.info.gz
post-installation fixup
gzipping man pages under /nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2/bin
patching script interpreter paths in /nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2
/nix/store/k4z9fiag0jd2mndhdgsz1794hrcf4awk-ne-3.1.2
```
