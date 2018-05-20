From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.36.1 -> 0.37.0
Date: Sun, 20 May 2018 20:31:59 +0000
Message-ID: <40833.c390510182@nixpkgs.nixlore.dev>
In-Reply-To: <40833@nixpkgs.nixlore.dev>
References: <40833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40833#issuecomment-390510182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40833&attempt_id=b47c02e1-d32b-41b6-ba07-275043c75e27)

Attempted: rust-bindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjsqpnqavrlyhvbchks0i93477wvffza-rust-bindgen-0.37.0/bin
patching script interpreter paths in /nix/store/rjsqpnqavrlyhvbchks0i93477wvffza-rust-bindgen-0.37.0
/nix/store/rjsqpnqavrlyhvbchks0i93477wvffza-rust-bindgen-0.37.0
```
