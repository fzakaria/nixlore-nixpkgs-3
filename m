From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 21:54:56 +0000
Message-ID: <43719.c406086463@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-406086463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=d3293099-4155-43d7-a743-e49d1046d37c)

Attempted: npth, gnupg

Partial log (click to expand)
```
gzipping man pages under /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/lib  /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/libexec  /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/bin  /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8
/nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
/nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8...
moving /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/sbin/* to /nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8/bin
/nix/store/k3xsk2q21c42fvy7f8vzzqdwlpb1apjx-npth-1.6
/nix/store/0ap3yjg5lkwy94rr5w879ncx49kanf67-gnupg-2.2.8
```
