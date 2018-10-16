From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vbam: unstable-2017-09-04 -> 2.1.0
Date: Tue, 16 Oct 2018 14:43:05 +0000
Message-ID: <48566.c430265034@nixpkgs.nixlore.dev>
In-Reply-To: <48566@nixpkgs.nixlore.dev>
References: <48566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48566#issuecomment-430265034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48566&attempt_id=135bab66-69da-4fa8-a12d-b201d8b40fd0)

Attempted: vbam

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9cq0d29gr40ys3cacn9mnzy7s460ffx0-visualboyadvance-m-2.1.0
shrinking /nix/store/9cq0d29gr40ys3cacn9mnzy7s460ffx0-visualboyadvance-m-2.1.0/bin/vbam
gzipping man pages under /nix/store/9cq0d29gr40ys3cacn9mnzy7s460ffx0-visualboyadvance-m-2.1.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cq0d29gr40ys3cacn9mnzy7s460ffx0-visualboyadvance-m-2.1.0/bin
patching script interpreter paths in /nix/store/9cq0d29gr40ys3cacn9mnzy7s460ffx0-visualboyadvance-m-2.1.0
checking for references to /build in /nix/store/9cq0d29gr40ys3cacn9mnzy7s460ffx0-visualboyadvance-m-2.1.0...
/nix/store/9cq0d29gr40ys3cacn9mnzy7s460ffx0-visualboyadvance-m-2.1.0
```
