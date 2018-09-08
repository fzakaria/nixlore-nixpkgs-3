From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Adds patch for missing synctex header. (Fixes zathura build)
Date: Sat, 08 Sep 2018 20:07:25 +0000
Message-ID: <46376.c419669538@nixpkgs.nixlore.dev>
In-Reply-To: <46376@nixpkgs.nixlore.dev>
References: <46376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46376#issuecomment-419669538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46376&attempt_id=5c363ab3-be6f-4d82-a952-ff94f56df886)

Attempted: texlive.bin.core

Partial log (click to expand)
```
shrinking /nix/store/1npng9vq3grnf6isc4l7qda56y8zg5d8-texlive-bin-2018/lib/libsynctex.so.1.21.0
shrinking /nix/store/1npng9vq3grnf6isc4l7qda56y8zg5d8-texlive-bin-2018/lib/libkpathsea.so.6.3.0
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1npng9vq3grnf6isc4l7qda56y8zg5d8-texlive-bin-2018/lib  /nix/store/1npng9vq3grnf6isc4l7qda56y8zg5d8-texlive-bin-2018/bin
patching script interpreter paths in /nix/store/1npng9vq3grnf6isc4l7qda56y8zg5d8-texlive-bin-2018
checking for references to /build in /nix/store/1npng9vq3grnf6isc4l7qda56y8zg5d8-texlive-bin-2018...
shrinking RPATHs of ELF executables and libraries in /nix/store/fd52y4405sc62a2j2q70d2rv9pd2ajm4-texlive-bin-2018-doc
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fd52y4405sc62a2j2q70d2rv9pd2ajm4-texlive-bin-2018-doc
checking for references to /build in /nix/store/fd52y4405sc62a2j2q70d2rv9pd2ajm4-texlive-bin-2018-doc...
```
