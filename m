From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.27 -> 1.28
Date: Tue, 20 Mar 2018 18:25:25 +0000
Message-ID: <37475.c374706480@nixpkgs.nixlore.dev>
In-Reply-To: <37475@nixpkgs.nixlore.dev>
References: <37475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37475#issuecomment-374706480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37475&attempt_id=0cb84cdb-449f-4493-a57b-83d38fb129a9)

Attempted: libgpgerror

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/98n4i05cx5fh0px7zrkd5rmbgvq28q0g-libgpg-error-1.28
gzipping man pages under /nix/store/lfg8lk2dcf2f2i3y5jgi2j0pm9qr0y99-libgpg-error-1.28-dev/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfg8lk2dcf2f2i3y5jgi2j0pm9qr0y99-libgpg-error-1.28-dev/bin
patching script interpreter paths in /nix/store/lfg8lk2dcf2f2i3y5jgi2j0pm9qr0y99-libgpg-error-1.28-dev
/nix/store/lfg8lk2dcf2f2i3y5jgi2j0pm9qr0y99-libgpg-error-1.28-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/lfg8lk2dcf2f2i3y5jgi2j0pm9qr0y99-libgpg-error-1.28-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/yfd6xwc84sn9c92ywb04jh9wd6kqi33q-libgpg-error-1.28-info
/nix/store/98n4i05cx5fh0px7zrkd5rmbgvq28q0g-libgpg-error-1.28
```
