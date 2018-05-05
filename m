From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: init at 0.1.6
Date: Sat, 05 May 2018 14:33:36 +0000
Message-ID: <40002.c386809792@nixpkgs.nixlore.dev>
In-Reply-To: <40002@nixpkgs.nixlore.dev>
References: <40002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40002#issuecomment-386809792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40002&attempt_id=bcef83cd-e2a5-4b2e-ac2e-e6c80545bfa3)

Attempted: powerline-rs

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fki3xkh4vcyqyvczyzajr8hrcs89n9sb-powerline-rs-0.1.6
shrinking /nix/store/fki3xkh4vcyqyvczyzajr8hrcs89n9sb-powerline-rs-0.1.6/bin/powerline-rs
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fki3xkh4vcyqyvczyzajr8hrcs89n9sb-powerline-rs-0.1.6/bin
patching script interpreter paths in /nix/store/fki3xkh4vcyqyvczyzajr8hrcs89n9sb-powerline-rs-0.1.6
checking for references to /build in /nix/store/fki3xkh4vcyqyvczyzajr8hrcs89n9sb-powerline-rs-0.1.6...
/nix/store/fki3xkh4vcyqyvczyzajr8hrcs89n9sb-powerline-rs-0.1.6
```
