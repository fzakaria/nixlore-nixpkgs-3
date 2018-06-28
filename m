From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 28 Jun 2018 09:27:27 +0000
Message-ID: <42721.c400972620@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-400972620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42721&attempt_id=a1c80cc0-1a9c-4840-9967-24ceb5771f17)

Attempted: simgrid

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20
shrinking /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20/bin/graphicator
shrinking /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20/bin/smpimain
shrinking /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20/lib/libsimgrid.so.3.20
gzipping man pages under /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20/lib  /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20/bin
/nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20
patching script interpreter paths in /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20
checking for references to /build in /nix/store/ibvq958giaw8f5wfmvr03vdf7yvv7ax0-simgrid-3.20...
```
