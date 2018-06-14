From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 23.0.0 -> 24.0.0
Date: Thu, 14 Jun 2018 09:52:28 +0000
Message-ID: <41983.c397239008@nixpkgs.nixlore.dev>
In-Reply-To: <41983@nixpkgs.nixlore.dev>
References: <41983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41983#issuecomment-397239008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41983&attempt_id=b66b17ef-d922-4d3a-a092-3dd3fc38fef3)

Attempted: mkvtoolnix

Partial log (click to expand)
```
shrinking /nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0/bin/mkvextract
shrinking /nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0/bin/mkvinfo
shrinking /nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0/bin/mkvmerge
gzipping man pages under /nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0/bin
patching script interpreter paths in /nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0
checking for references to /build in /nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0...
postPatchMkspecs
/nix/store/il561mr7vzl9gj4cdaqf45bjs9gjxgv0-mkvtoolnix-24.0.0
```
