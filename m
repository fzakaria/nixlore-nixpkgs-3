From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 14:02:14 +0000
Message-ID: <39968.c386611028@nixpkgs.nixlore.dev>
In-Reply-To: <39968@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#issuecomment-386611028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39968&attempt_id=2d7ffcec-6a2c-482d-8d5f-20a2e272af50)

Attempted: xidlehook

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5354zlm82basnrfa2y0qa98zsr1fcp1q-xidlehook-0.4.5/bin
patching script interpreter paths in /nix/store/5354zlm82basnrfa2y0qa98zsr1fcp1q-xidlehook-0.4.5
/nix/store/5354zlm82basnrfa2y0qa98zsr1fcp1q-xidlehook-0.4.5
```
