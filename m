From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.32 -> 5.33
Date: Tue, 17 Apr 2018 13:02:12 +0000
Message-ID: <39063.c381983963@nixpkgs.nixlore.dev>
In-Reply-To: <39063@nixpkgs.nixlore.dev>
References: <39063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39063#issuecomment-381983963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39063&attempt_id=ca147fab-7139-41d6-9370-587d4f83239b)

Attempted: file

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-file-5.33.drv-0/file-5.33'
make[1]: Leaving directory '/private/tmp/nix-build-file-5.33.drv-0/file-5.33'
post-installation fixup
gzipping man pages under /nix/store/gwakbghw8j30ay5l07pmkiz49bd1lsw6-file-5.33/share/man/
strip is /nix/store/f44c6wn75kk2r4i0bvappi6yrlj2m8b9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gwakbghw8j30ay5l07pmkiz49bd1lsw6-file-5.33/lib  /nix/store/gwakbghw8j30ay5l07pmkiz49bd1lsw6-file-5.33/bin
patching script interpreter paths in /nix/store/gwakbghw8j30ay5l07pmkiz49bd1lsw6-file-5.33
/nix/store/gwakbghw8j30ay5l07pmkiz49bd1lsw6-file-5.33
```
