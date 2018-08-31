From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo: patch for compatibility with cmake 3.12
Date: Fri, 31 Aug 2018 11:55:54 +0000
Message-ID: <45857.c417641715@nixpkgs.nixlore.dev>
In-Reply-To: <45857@nixpkgs.nixlore.dev>
References: <45857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45857#issuecomment-417641715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45857&attempt_id=27ec482b-f7fc-4e34-89c7-5fd60a2fa96a)

Attempted: podofo

Partial log (click to expand)
```
shrinking /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/bin/podofoxmp
shrinking /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/bin/podofoimgextract
shrinking /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/bin/podofosign
shrinking /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/bin/podofoimg2pdf
shrinking /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/bin/podofoencrypt
gzipping man pages under /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/lib  /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6/bin
patching script interpreter paths in /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6
checking for references to /build in /nix/store/2qcdzq5halgznp5ia8zlyfg4nmq29l69-podofo-0.9.6...
```
