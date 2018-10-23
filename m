From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: init at 0.16.0
Date: Tue, 23 Oct 2018 17:16:05 +0000
Message-ID: <48578.c432337982@nixpkgs.nixlore.dev>
In-Reply-To: <48578@nixpkgs.nixlore.dev>
References: <48578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48578#issuecomment-432337982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48578&attempt_id=5d6363d6-7820-45fc-afeb-ba40eaf85100)

Attempted: skaffold

Partial log (click to expand)
```
github.com/GoogleContainerTools/skaffold/cmd/skaffold
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5qr9wpzjm2lcc475qkgikx2970byw3z5-skaffold-0.16.0-bin
shrinking /nix/store/5qr9wpzjm2lcc475qkgikx2970byw3z5-skaffold-0.16.0-bin/bin/skaffold
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qr9wpzjm2lcc475qkgikx2970byw3z5-skaffold-0.16.0-bin/bin
patching script interpreter paths in /nix/store/5qr9wpzjm2lcc475qkgikx2970byw3z5-skaffold-0.16.0-bin
checking for references to /build in /nix/store/5qr9wpzjm2lcc475qkgikx2970byw3z5-skaffold-0.16.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
