From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 21.0.0 -> 22.0.0
Date: Mon, 02 Apr 2018 17:20:22 +0000
Message-ID: <38346.c377983983@nixpkgs.nixlore.dev>
In-Reply-To: <38346@nixpkgs.nixlore.dev>
References: <38346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38346#issuecomment-377983983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38346&attempt_id=713cab54-9f43-42d2-b1ee-2be0d1356832)

Attempted: mkvtoolnix

Partial log (click to expand)
```
shrinking /nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0/bin/mkvextract
shrinking /nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0/bin/mkvinfo
shrinking /nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0/bin/mkvmerge
gzipping man pages under /nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0/bin
patching script interpreter paths in /nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0
checking for references to /build in /nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0...
postPatchMkspecs
/nix/store/sgcrrddfr33chaqk70392qgj9p79q7k9-mkvtoolnix-22.0.0
```
