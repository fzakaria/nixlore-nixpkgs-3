From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.27 -> 2.27.1
Date: Sun, 22 Jul 2018 01:43:52 +0000
Message-ID: <43942.c406835054@nixpkgs.nixlore.dev>
In-Reply-To: <43942@nixpkgs.nixlore.dev>
References: <43942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43942#issuecomment-406835054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43942&attempt_id=778c72dc-317f-427a-8da7-a525ffec2465)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/v9rwb9w420a6v825yn7pmdnw121f9hpc-feh-2.27.1/share': Directory not empty
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v9rwb9w420a6v825yn7pmdnw121f9hpc-feh-2.27.1/bin
patching script interpreter paths in /nix/store/v9rwb9w420a6v825yn7pmdnw121f9hpc-feh-2.27.1
gzipping man pages under /nix/store/1sqc4ccrr32dbrn5rpbs55hl2y7kkfhq-feh-2.27.1-man/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1sqc4ccrr32dbrn5rpbs55hl2y7kkfhq-feh-2.27.1-man
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/4d8q52k5dnillig2rs16gq834lg9m84g-feh-2.27.1-doc
/nix/store/v9rwb9w420a6v825yn7pmdnw121f9hpc-feh-2.27.1
```
