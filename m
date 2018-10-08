From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyemu: init at 2018-09-23
Date: Mon, 08 Oct 2018 17:41:54 +0000
Message-ID: <47960.c427920510@nixpkgs.nixlore.dev>
In-Reply-To: <47960@nixpkgs.nixlore.dev>
References: <47960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47960#issuecomment-427920510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47960&attempt_id=13ace032-7655-46bd-8897-6eb46fae7f97)

Attempted: tinyemu

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23
shrinking /nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23/bin/splitimg
shrinking /nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23/bin/build_filelist
shrinking /nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23/bin/temu
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23/bin
patching script interpreter paths in /nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23
checking for references to /build in /nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23...
/nix/store/8sdr20pgjkgp3rl2wacz06m28xgb6aay-tinyemu-2018-09-23
```
