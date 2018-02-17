From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: init at 1.8.0
Date: Sat, 17 Feb 2018 10:55:47 +0000
Message-ID: <33247.c366433403@nixpkgs.nixlore.dev>
In-Reply-To: <33247@nixpkgs.nixlore.dev>
References: <33247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33247#issuecomment-366433403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33247&attempt_id=bbbf8787-2f74-4a83-880b-36fc86dfa03a)

Partial log (click to expand)
```
shrinking /nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0/bin/fmeasure
shrinking /nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0/bin/rigctl-wsjtx
shrinking /nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0/bin/rigctld-wsjtx
gzipping man pages under /nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0/bin
patching script interpreter paths in /nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0
checking for references to /build in /nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0...
postPatchMkspecs
/nix/store/f4zgviwmdjm9hr3qcqi3z8ivmp477lhg-wsjtx-1.8.0
```
