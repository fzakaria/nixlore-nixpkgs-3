From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 22.0.0 -> 23.0.0
Date: Sat, 12 May 2018 13:01:53 +0000
Message-ID: <40081.c388553758@nixpkgs.nixlore.dev>
In-Reply-To: <40081@nixpkgs.nixlore.dev>
References: <40081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40081#issuecomment-388553758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40081&attempt_id=9c7f951f-2acf-417f-90d5-c780d4b080a9)

Attempted: mkvtoolnix

Partial log (click to expand)
```
shrinking /nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0/bin/mkvextract
shrinking /nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0/bin/mkvpropedit
shrinking /nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0/bin/mkvtoolnix-gui
gzipping man pages under /nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0/bin
patching script interpreter paths in /nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0
checking for references to /build in /nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0...
postPatchMkspecs
/nix/store/w0d34fvfn44fz3r7r3zvk8zz2b7cggj3-mkvtoolnix-23.0.0
```
