From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: init at 0.1.1
Date: Tue, 22 May 2018 07:11:01 +0000
Message-ID: <40896.c390886263@nixpkgs.nixlore.dev>
In-Reply-To: <40896@nixpkgs.nixlore.dev>
References: <40896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40896#issuecomment-390886263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40896&attempt_id=10eb2161-f6e2-4eef-a475-d0f268768f85)

Attempted: nix-du

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/17d8crcsx6x4hc71f0x2rscwbpirx1dl-nix-du-0.1.1
shrinking /nix/store/17d8crcsx6x4hc71f0x2rscwbpirx1dl-nix-du-0.1.1/bin/nix-du
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/17d8crcsx6x4hc71f0x2rscwbpirx1dl-nix-du-0.1.1/bin
patching script interpreter paths in /nix/store/17d8crcsx6x4hc71f0x2rscwbpirx1dl-nix-du-0.1.1
checking for references to /build in /nix/store/17d8crcsx6x4hc71f0x2rscwbpirx1dl-nix-du-0.1.1...
/nix/store/17d8crcsx6x4hc71f0x2rscwbpirx1dl-nix-du-0.1.1
```
