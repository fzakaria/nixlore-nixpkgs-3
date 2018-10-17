From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: add python3 to buildInputs
Date: Wed, 17 Oct 2018 08:35:42 +0000
Message-ID: <48611.c430539805@nixpkgs.nixlore.dev>
In-Reply-To: <48611@nixpkgs.nixlore.dev>
References: <48611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48611#issuecomment-430539805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48611&attempt_id=bd9df359-463b-49e3-a910-f512de830a8c)

Attempted: nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/xjskscy69ljk7kjsji4lraa60yxr7cng-nfs-utils-2.3.3-lib/lib/libnfsidmap.so.1.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjskscy69ljk7kjsji4lraa60yxr7cng-nfs-utils-2.3.3-lib/lib
patching script interpreter paths in /nix/store/xjskscy69ljk7kjsji4lraa60yxr7cng-nfs-utils-2.3.3-lib
checking for references to /build in /nix/store/xjskscy69ljk7kjsji4lraa60yxr7cng-nfs-utils-2.3.3-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/ix47f7rvwib61dc6rnk384kznm78ljf3-nfs-utils-2.3.3-man
gzipping man pages under /nix/store/ix47f7rvwib61dc6rnk384kznm78ljf3-nfs-utils-2.3.3-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ix47f7rvwib61dc6rnk384kznm78ljf3-nfs-utils-2.3.3-man
checking for references to /build in /nix/store/ix47f7rvwib61dc6rnk384kznm78ljf3-nfs-utils-2.3.3-man...
```
