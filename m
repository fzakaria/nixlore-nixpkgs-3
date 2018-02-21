From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Wed, 21 Feb 2018 10:16:39 +0000
Message-ID: <35142.c367277334@nixpkgs.nixlore.dev>
In-Reply-To: <35142@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#issuecomment-367277334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35142&attempt_id=f1a6e1f8-fd10-4293-b77f-8aff3cda82c9)

Partial log (click to expand)
```
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7i4j0jljxbnwl3bckh3m7vaw0w70j00z-rpm-4.14.0-dev/lib
patching script interpreter paths in /nix/store/7i4j0jljxbnwl3bckh3m7vaw0w70j00z-rpm-4.14.0-dev
checking for references to /build in /nix/store/7i4j0jljxbnwl3bckh3m7vaw0w70j00z-rpm-4.14.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ygzzsqjlhisjj1grmqmsrdkzznp4f5s3-rpm-4.14.0-man
gzipping man pages under /nix/store/ygzzsqjlhisjj1grmqmsrdkzznp4f5s3-rpm-4.14.0-man/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ygzzsqjlhisjj1grmqmsrdkzznp4f5s3-rpm-4.14.0-man
checking for references to /build in /nix/store/ygzzsqjlhisjj1grmqmsrdkzznp4f5s3-rpm-4.14.0-man...
/nix/store/6pc27mkrqiby02nhc3pm04clrdc04dhz-rpm-4.14.0
```
