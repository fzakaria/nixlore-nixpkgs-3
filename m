From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.25.8 -> 1.25.10
Date: Fri, 09 Mar 2018 10:04:08 +0000
Message-ID: <36623.c371768946@nixpkgs.nixlore.dev>
In-Reply-To: <36623@nixpkgs.nixlore.dev>
References: <36623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36623#issuecomment-371768946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36623&attempt_id=b0174aab-4414-4fe4-ae81-9c7e0cc4471c)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 src/libmpg123/mpg123.h src/libout123/out123.h '/nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10/include'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 libmpg123.pc libout123.pc '/nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-mpg123-1.25.10.drv-0/mpg123-1.25.10'
post-installation fixup
gzipping man pages under /nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10/lib  /nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10/bin
patching script interpreter paths in /nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10
/nix/store/jvigm886g44jnpmg09q6l5zdv1pz2d2p-mpg123-1.25.10
```
