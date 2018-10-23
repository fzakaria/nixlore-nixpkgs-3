From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.rpm: 4.14.2 -> 4.14.2.1
Date: Tue, 23 Oct 2018 17:53:46 +0000
Message-ID: <48903.c432352060@nixpkgs.nixlore.dev>
In-Reply-To: <48903@nixpkgs.nixlore.dev>
References: <48903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48903#issuecomment-432352060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48903&attempt_id=84061640-e16a-44f2-a2cb-9b96b563ac75)

Attempted: python27Packages.rpm

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c74qd83gran5q67bnybvj72xcng3dq7b-rpm-4.14.2.1-dev/lib
patching script interpreter paths in /nix/store/c74qd83gran5q67bnybvj72xcng3dq7b-rpm-4.14.2.1-dev
checking for references to /build in /nix/store/c74qd83gran5q67bnybvj72xcng3dq7b-rpm-4.14.2.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/9c98nlikfmwfplwcmxr3pp6bxm8xiy3k-rpm-4.14.2.1-man
gzipping man pages under /nix/store/9c98nlikfmwfplwcmxr3pp6bxm8xiy3k-rpm-4.14.2.1-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9c98nlikfmwfplwcmxr3pp6bxm8xiy3k-rpm-4.14.2.1-man
checking for references to /build in /nix/store/9c98nlikfmwfplwcmxr3pp6bxm8xiy3k-rpm-4.14.2.1-man...
/nix/store/8vvp463jmaq1rcf9rvjdd74v14lk78r5-rpm-4.14.2.1
```
