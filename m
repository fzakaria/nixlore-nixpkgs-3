From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.19.0.5 -> 1.19.2
Date: Tue, 16 Oct 2018 07:26:42 +0000
Message-ID: <48534.c430130337@nixpkgs.nixlore.dev>
In-Reply-To: <48534@nixpkgs.nixlore.dev>
References: <48534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48534#issuecomment-430130337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48534&attempt_id=95731495-986b-4a03-8247-17c9a5f3799e)

Attempted: dpkg

Partial log (click to expand)
```
shrinking /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/bin/dpkg
shrinking /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/bin/dpkg-split
shrinking /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/bin/dpkg-deb
gzipping man pages under /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/lib  /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/bin  /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/sbin
patching script interpreter paths in /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2
checking for references to /build in /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2...
moving /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/sbin/* to /nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2/bin
/nix/store/ak5kzgym7pg4k366drs1crb9fqs3infn-dpkg-1.19.2
```
