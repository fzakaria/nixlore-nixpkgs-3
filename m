From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.8 -> 1.4.9
Date: Sun, 04 Nov 2018 12:17:45 +0000
Message-ID: <49745.c435664812@nixpkgs.nixlore.dev>
In-Reply-To: <49745@nixpkgs.nixlore.dev>
References: <49745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49745#issuecomment-435664812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49745&attempt_id=fde54be7-8cef-4433-b422-6d1ed0495d14)

Attempted: xapian

Partial log (click to expand)
```
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/birhlbrxzqxci0zzpysdzsk1fzy2c5s8-xapian-1.4.9/lib  /nix/store/birhlbrxzqxci0zzpysdzsk1fzy2c5s8-xapian-1.4.9/bin
patching script interpreter paths in /nix/store/birhlbrxzqxci0zzpysdzsk1fzy2c5s8-xapian-1.4.9
/nix/store/birhlbrxzqxci0zzpysdzsk1fzy2c5s8-xapian-1.4.9/bin/xapian-config: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/y975bpv8sqykf0qrc0xxgmcvqkm485xv-xapian-1.4.9-man/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/y975bpv8sqykf0qrc0xxgmcvqkm485xv-xapian-1.4.9-man
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bc7sb8sczrnq4748p9zkv4bgbf3m5hvl-xapian-1.4.9-doc
/nix/store/birhlbrxzqxci0zzpysdzsk1fzy2c5s8-xapian-1.4.9
```
