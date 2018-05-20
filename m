From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.36.1 -> 0.37.0
Date: Sun, 20 May 2018 20:34:50 +0000
Message-ID: <40833.c390510423@nixpkgs.nixlore.dev>
In-Reply-To: <40833@nixpkgs.nixlore.dev>
References: <40833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40833#issuecomment-390510423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40833&attempt_id=077566a2-bdc6-41f4-8715-99c0b1829456)

Attempted: rust-bindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k2j3vjyg9d8gyqxk6m2nqg1kbb7i5g1g-rust-bindgen-0.37.0
shrinking /nix/store/k2j3vjyg9d8gyqxk6m2nqg1kbb7i5g1g-rust-bindgen-0.37.0/bin/.bindgen-wrapped
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2j3vjyg9d8gyqxk6m2nqg1kbb7i5g1g-rust-bindgen-0.37.0/bin
patching script interpreter paths in /nix/store/k2j3vjyg9d8gyqxk6m2nqg1kbb7i5g1g-rust-bindgen-0.37.0
checking for references to /build in /nix/store/k2j3vjyg9d8gyqxk6m2nqg1kbb7i5g1g-rust-bindgen-0.37.0...
/nix/store/k2j3vjyg9d8gyqxk6m2nqg1kbb7i5g1g-rust-bindgen-0.37.0
```
