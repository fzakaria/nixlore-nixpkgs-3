From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qcomicbook.
Date: Wed, 25 Jul 2018 03:56:15 +0000
Message-ID: <44074.c407625568@nixpkgs.nixlore.dev>
In-Reply-To: <44074@nixpkgs.nixlore.dev>
References: <44074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44074#issuecomment-407625568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44074&attempt_id=4629bb5a-2b18-49fe-af9a-6a344153311f)

Attempted: qcomicbook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1r8gx478p2lda7sdzdfn562j1mdy53f6-qcomicbook-0.9.1
shrinking /nix/store/1r8gx478p2lda7sdzdfn562j1mdy53f6-qcomicbook-0.9.1/bin/qcomicbook
gzipping man pages under /nix/store/1r8gx478p2lda7sdzdfn562j1mdy53f6-qcomicbook-0.9.1/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1r8gx478p2lda7sdzdfn562j1mdy53f6-qcomicbook-0.9.1/bin
patching script interpreter paths in /nix/store/1r8gx478p2lda7sdzdfn562j1mdy53f6-qcomicbook-0.9.1
checking for references to /build in /nix/store/1r8gx478p2lda7sdzdfn562j1mdy53f6-qcomicbook-0.9.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/1r8gx478p2lda7sdzdfn562j1mdy53f6-qcomicbook-0.9.1
```
