From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: init at 0.1.1
Date: Tue, 22 May 2018 07:08:44 +0000
Message-ID: <40896.c390885765@nixpkgs.nixlore.dev>
In-Reply-To: <40896@nixpkgs.nixlore.dev>
References: <40896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40896#issuecomment-390885765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40896&attempt_id=ad8b2ee8-9377-4ab9-909d-cf8cb52956d2)

Attempted: nix-du

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s4vfzi6wg1mab1h0vqkpp3gjq6353x7a-nix-du-0.1.1
shrinking /nix/store/s4vfzi6wg1mab1h0vqkpp3gjq6353x7a-nix-du-0.1.1/bin/nix-du
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4vfzi6wg1mab1h0vqkpp3gjq6353x7a-nix-du-0.1.1/bin
patching script interpreter paths in /nix/store/s4vfzi6wg1mab1h0vqkpp3gjq6353x7a-nix-du-0.1.1
checking for references to /build in /nix/store/s4vfzi6wg1mab1h0vqkpp3gjq6353x7a-nix-du-0.1.1...
/nix/store/s4vfzi6wg1mab1h0vqkpp3gjq6353x7a-nix-du-0.1.1
```
