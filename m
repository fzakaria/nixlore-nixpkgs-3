From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Mon, 30 Jul 2018 21:04:44 +0000
Message-ID: <42940.c409009998@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-409009998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42940&attempt_id=24afd077-8d28-4bf0-92fd-eaf55a7f4203)

Attempted: xapian

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1qfs16rm1s59f6zar9cqrd812bwa72ph-xapian-1.4.7-man
gzipping man pages under /nix/store/1qfs16rm1s59f6zar9cqrd812bwa72ph-xapian-1.4.7-man/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1qfs16rm1s59f6zar9cqrd812bwa72ph-xapian-1.4.7-man
checking for references to /build in /nix/store/1qfs16rm1s59f6zar9cqrd812bwa72ph-xapian-1.4.7-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/518p8arar301bjma04h3iiny2s4hhd1h-xapian-1.4.7-doc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/518p8arar301bjma04h3iiny2s4hhd1h-xapian-1.4.7-doc
checking for references to /build in /nix/store/518p8arar301bjma04h3iiny2s4hhd1h-xapian-1.4.7-doc...
/nix/store/z6n4hjwsb707sl5kxgpphf2858jg889p-xapian-1.4.7
```
