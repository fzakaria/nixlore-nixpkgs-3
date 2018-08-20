From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteta: 17.12.3 -> 0.25.2
Date: Mon, 20 Aug 2018 03:23:46 +0000
Message-ID: <45362.c414187281@nixpkgs.nixlore.dev>
In-Reply-To: <45362@nixpkgs.nixlore.dev>
References: <45362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45362#issuecomment-414187281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45362&attempt_id=bd2f147c-961e-4ab6-8302-f0e570b300a8)

Attempted: okteta

Partial log (click to expand)
```
shrinking /nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2/lib/libkasten3gui.so.0.3.0
shrinking /nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2/lib/libokteta2core.so.0.9.1
shrinking /nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2/bin/okteta
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2/lib  /nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2/bin
patching script interpreter paths in /nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2
/nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vbiccm1c2gr40bvayjx75jpfkyas5fs6-okteta-0.25.2...
postPatchMkspecs
postPatchMkspecs
```
