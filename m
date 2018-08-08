From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.06.02 -> 18.07.00
Date: Wed, 08 Aug 2018 23:50:44 +0000
Message-ID: <44777.c411590596@nixpkgs.nixlore.dev>
In-Reply-To: <44777@nixpkgs.nixlore.dev>
References: <44777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44777#issuecomment-411590596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44777&attempt_id=ecd72d16-3058-45b2-ac0a-97490495ebf5)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00/bin/fwts
shrinking /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00/lib/fwts/libfwtsiasl.so.1.0.0
shrinking /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00/lib/fwts/libfwts.so.1.0.0
gzipping man pages under /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00/lib  /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00/bin
patching script interpreter paths in /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00
checking for references to /build in /nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00...
/nix/store/g02jfddvcf15rzz4ldhh00zjccnmwzr6-fwts-18.07.00
```
