From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: init at 0.1.1
Date: Tue, 22 May 2018 14:21:59 +0000
Message-ID: <40896.c391008882@nixpkgs.nixlore.dev>
In-Reply-To: <40896@nixpkgs.nixlore.dev>
References: <40896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40896#issuecomment-391008882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40896&attempt_id=024a5744-d20e-4b94-a445-a76b2ae303d7)

Attempted: nix-du

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hl867iq6gakfdvcxfgwz7afb1xs3iish-nix-du-0.1.1
shrinking /nix/store/hl867iq6gakfdvcxfgwz7afb1xs3iish-nix-du-0.1.1/bin/nix-du
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hl867iq6gakfdvcxfgwz7afb1xs3iish-nix-du-0.1.1/bin
patching script interpreter paths in /nix/store/hl867iq6gakfdvcxfgwz7afb1xs3iish-nix-du-0.1.1
checking for references to /build in /nix/store/hl867iq6gakfdvcxfgwz7afb1xs3iish-nix-du-0.1.1...
/nix/store/hl867iq6gakfdvcxfgwz7afb1xs3iish-nix-du-0.1.1
```
